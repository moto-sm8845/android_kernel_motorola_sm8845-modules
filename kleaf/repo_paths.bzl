# SPDX-License-Identifier: GPL-2.0-only

"""Paths relative to the main platform workspace.

Motorola's own checkout symlinks the SoC repos into top-level directories, so
their .bzl and BUILD files label them //soc-repo:... and
//motorola/kernel/modules:.... Neither package exists in this Lineage tree,
where the same sources live under vendor/motorola/, so a merge that brings
those labels back fails before analysis with "Every .bzl file must have a
corresponding package". Use the constants below, or the equivalent literal
path, when adding or fixing a label:

    //soc-repo:...                     -> //vendor/motorola/sm8845:...
    //motorola/kernel/modules/...      -> //vendor/motorola/sm8845-modules/motorola/...
    //vendor/qcom/opensource/...       -> //vendor/motorola/sm8845-modules/qcom/opensource/...
"""

SOC_REPO_PATH = "vendor/motorola/sm8845"
SOC_MODULES_REPO_PATH = "vendor/motorola/sm8845-modules"

def soc_label(target):
    """Return a label in the configured SoC kernel package."""
    return "//{}:{}".format(SOC_REPO_PATH, target)

def modules_path(path):
    """Return a workspace-relative path within the modules repository."""
    return "{}/{}".format(SOC_MODULES_REPO_PATH, path)

def modules_label(target):
    """Return a label within the configured modules repository."""
    return "//{}".format(modules_path(target))
