/// 2026 Clinical AI & Practice Management 3-Year TCO Formula Helper
module clinical_tco;

/// Compute 36-month veterinary PIMS + AI SOAP scribe TCO in USD.
double vetPimsThreeYearTco(double monthlyBase, double scribeAddonPerDvm, int dvmCount, double setupFee) {
    return (monthlyBase + scribeAddonPerDvm * dvmCount) * 36.0 + setupFee;
}

unittest {
    assert(vetPimsThreeYearTco(420.0, 0.0, 4, 1500.0) == 16620.0);
}
