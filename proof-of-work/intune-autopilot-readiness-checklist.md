# Intune / Autopilot readiness checklist

A generic, sanitized planning checklist for a Windows device rollout. Adapt it to your organization's approved standards and change process.

## Before enrollment
- [ ] Confirm device model, serial number and ownership/asset record.
- [ ] Confirm the device is supported and firmware is current.
- [ ] Confirm the intended user, deployment profile and enrollment method.
- [ ] Verify the device is correctly assigned in the approved Autopilot workflow.
- [ ] Confirm network access to required Microsoft enrollment and management services.
- [ ] Confirm licensing and required identity prerequisites with the administrator.

## Enrollment and configuration
- [ ] Complete the approved Autopilot out-of-box experience.
- [ ] Confirm the device joins the intended Entra ID state.
- [ ] Confirm Intune enrollment and check-in.
- [ ] Validate configuration profiles, compliance policies and security baselines.
- [ ] Confirm required applications install successfully.
- [ ] Validate endpoint protection, firewall and encryption status.

## User handoff
- [ ] Test sign-in and MFA using the user's approved method.
- [ ] Validate core business apps, email, collaboration and printing as applicable.
- [ ] Confirm update status and restart requirements.
- [ ] Record asset assignment and deployment outcome in the approved system.
- [ ] Share support guidance and close the deployment task with notes.

## Operational safeguards
- Follow documented change approval and rollback procedures.
- Use least privilege; do not place credentials, tenant IDs, device identifiers or customer data in public examples.
- Record exceptions and escalate policy or security failures rather than bypassing controls.

**Note:** This is a portfolio demonstration checklist, not an official Microsoft or employer procedure.
