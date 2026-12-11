use std::path::PathBuf;

use derive_typst_intoval::{IntoDict, IntoValue};

use crate::{
    deliverable::DeliverablePackage,
    deliverables::typst_pdf::{TypstPdf, build_engine},
    product::Product,
};

pub struct HkezcLeakyGut {
    pub input_json: PathBuf,
    pub template_display_name: String,
}

#[derive(Debug, Clone, PartialEq, IntoValue, IntoDict)]
struct HkezcLeakyGutTemplateArgs {}

impl Product for HkezcLeakyGut {
    fn deliverables(&self) -> DeliverablePackage {
        DeliverablePackage(vec![Box::new(TypstPdf {
            input_json: self.input_json.clone(),
            engine: build_engine("HKEZC_Leaky_Gut_CN", "HKEZC_Leaky_Gut_CN"),
            args: HkezcLeakyGutTemplateArgs {}.into_dict(),
            template_display_name: self.template_display_name.clone(),
        })])
    }
}
