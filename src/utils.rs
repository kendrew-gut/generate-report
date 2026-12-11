use std::path::Path;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[allow(non_camel_case_types)]
pub enum Lang {
    EN_US,
    ZH_CN,
}

pub type FileContents = Vec<u8>;

pub fn templates() -> &'static [&'static str] {
    &[
        "Gleneagles_ENG",
        "Gleneagles_ENG (white label)",
        "Gleneagles_CN",
        "Gleneagles_CN (white label)",
        "Platinum_ENG",
        "HKEZC_CN",
        "HKEZC_Leaky_Gut_CN"
    ]
}

pub fn sample_id_from_input_json_path(input_json_path: impl AsRef<Path>) -> String {
    input_json_path
        .as_ref()
        .file_name()
        .unwrap()
        .to_str()
        .unwrap()
        .split("_")
        .nth(0)
        .unwrap()
        .to_string()
}
