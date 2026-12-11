// Prevent console window in addition to Slint window in Windows release builds when, e.g., starting the app via file manager. Ignored on other platforms.
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

mod deliverable;
mod deliverables;
mod product;
mod products;
mod utils;

use std::{path::PathBuf, thread, time::Duration};

use rfd::AsyncFileDialog;
use slint::{Model, ModelRc, SharedString, VecModel, spawn_local};
use tokio::sync::oneshot;

use crate::{
    product::Product,
    products::{
        gleneagles::Gleneagles, hkezc::Hkezc, hkezc_leaky_gut::HkezcLeakyGut, platinum::Platinum,
    },
    utils::{Lang, sample_id_from_input_json_path, templates},
};

slint::include_modules!();

fn on_select_inputs(app: AppWindow) {
    _ = spawn_local({
        let app = app.clone_strong();
        async move {
            if let Some(mut files) = AsyncFileDialog::new()
                .add_filter("Report Input", &["json"])
                .pick_files()
                .await
            {
                files.sort_by_key(|file| file.file_name());
                app.set_inputs(ModelRc::new(VecModel::from_iter(files.iter().map(
                    |file| {
                        Input {
                            name: SharedString::from(
                                file.path()
                                    .components()
                                    .next_back()
                                    .unwrap()
                                    .as_os_str()
                                    .to_str()
                                    .unwrap(),
                            ),
                            path: SharedString::from(file.path().to_str().unwrap()),
                        }
                    },
                ))));
            }
        }
    })
    .inspect_err(|e| eprintln!("Could not select file: {e}"));
}

fn on_generate(app: AppWindow, inputs: ModelRc<Input>, template_index: i32) {
    let (sender, receiver) = oneshot::channel();
    app.set_is_generating(true);

    let inputs = inputs
        .iter()
        .map(|input| PathBuf::from(input.path.as_str().to_string()))
        .collect::<Vec<_>>();
    let template_display_name = templates()[template_index as usize].to_string();

    thread::spawn(move || {
        println!("Inputs: {inputs:?}, selected template: {template_display_name}");
        let mut is_successful = true;
        for input_json in inputs {
            let input_json = input_json.clone();
            let template_display_name = template_display_name.clone();
            let sample_id = sample_id_from_input_json_path(&input_json);
            let destination_folder = PathBuf::from(
                input_json
                    .parent()
                    .expect("No parent folder for input json"),
            );

            let deliverable_package = match &template_display_name[..] {
                "Gleneagles_ENG" => Gleneagles {
                    lang: Lang::EN_US,
                    show_gleneagles_logo: true,
                    input_json,
                    template_display_name,
                }
                .deliverables(),
                "Gleneagles_ENG (white label)" => Gleneagles {
                    lang: Lang::EN_US,
                    show_gleneagles_logo: false,
                    input_json,
                    template_display_name,
                }
                .deliverables(),
                "Gleneagles_CN" => Gleneagles {
                    lang: Lang::ZH_CN,
                    show_gleneagles_logo: true,
                    input_json,
                    template_display_name,
                }
                .deliverables(),
                "Gleneagles_CN (white label)" => Gleneagles {
                    lang: Lang::ZH_CN,
                    show_gleneagles_logo: false,
                    input_json,
                    template_display_name,
                }
                .deliverables(),
                "Platinum_ENG" => Platinum {
                    input_json,
                    template_display_name,
                }
                .deliverables(),
                "HKEZC_CN" => Hkezc {
                    input_json,
                    template_display_name,
                }
                .deliverables(),
                "HKEZC_Leaky_Gut_CN" => HkezcLeakyGut {
                    input_json,
                    template_display_name,
                }
                .deliverables(),
                _ => {
                    eprintln!("Encountered unexpected template {template_display_name}");
                    is_successful = false;
                    break;
                }
            };

            if let Err(err) =
                deliverable_package.deliver(destination_folder, Some(sample_id + " Report"))
            {
                is_successful = false;
                eprintln!("Error while compiling template:\n {err}");
                break;
            }
        }

        _ = sender.send(is_successful);
    });

    let app = app.clone_strong();
    _ = spawn_local(async_compat::Compat::new(async move {
        if let Ok(successful) = receiver.await {
            if successful {
                app.set_show_success(true);
                tokio::time::sleep(Duration::from_secs(1)).await;
                app.set_show_success(false);
            } else {
                app.set_show_failure(true);
                tokio::time::sleep(Duration::from_secs(1)).await;
                app.set_show_failure(false);
            }
        }
        app.set_is_generating(false);
    }));
}

fn main() -> anyhow::Result<()> {
    let app = AppWindow::new()?;
    app.set_templates(ModelRc::new(VecModel::from_iter(
        templates().into_iter().map(|template| SelectItem {
            label: SharedString::from(*template),
            value: SharedString::from(*template),
        }),
    )));
    app.on_select_inputs({
        let app = app.clone_strong();
        move || on_select_inputs(app.clone_strong())
    });
    app.on_clear_inputs({
        let app = app.clone_strong();
        move || app.set_inputs(ModelRc::new(VecModel::from_iter([])))
    });
    app.on_generate({
        let app = app.clone_strong();
        move |inputs, template_index| on_generate(app.clone_strong(), inputs, template_index)
    });
    app.run()?;
    Ok(())
}
