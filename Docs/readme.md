## Business Context

Built for a global bank running payment workloads on AWS, where regulators demand evidence, security demands isolation, and delivery teams still need to ship fast. This platform delivers all three through code: reduced blast radius, least privilege and a full audit trail on every change.

| Risk | Control | Component |
|---|---|---|
| Dev mistake reaches prod (large blast radius) | Reduced blast radius: separate accounts, state and keys per environment | Organizations, AFT, per-env state and KMS |
| Teams weaken guardrails | Preventive policies no team can override | SCPs at OU level |
| Over-privileged access | Least privilege, no static credentials | OIDC roles, cross-account assume-role |
| Leaked or stale secrets | Central secrets management, rotation | Vault, Secrets Manager |
| Payment data exposure | Network segmentation, encryption | VPC per env, endpoints, KMS |
| Audit and GDPR evidence | Immutable logs, policy-as-code, eu-central-1 only | CloudTrail, Config, OPA |
| Manual change and drift | Git as the only change path, drift detection | PR gates, daily drift run |
| Outage or data loss | Defined recovery targets (RTO 1h, RPO 15 min) | AWS Backup, Terraform rebuild |



## Architecture 

**Network & Trust Boundaries**
<img width="100%" alt="Network and Trust Boundaries" src="https://github.com/user-attachments/assets/80e43430-060a-4723-9f44-6e4d78fe326c" />


**Transaction & Encryption Flow**
<img width="3083" height="1236" alt="diagram-2" src="https://github.com/user-attachments/assets/2726e5c2-49ac-4343-8a0b-b23518ac5524" />


**Zero-Trust CI/CD Pipeline**
<img width="4449" height="772" alt="diagram" src="https://github.com/user-attachments/assets/c4f71ef9-0ee0-40a9-b2f9-81713eb99594" />

<svg class="light" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 3083.58 1236.5" width="3083.58" height="1236.5" id="md316f9__root" data-diagram-type="sequence">
  <style data-mercat-style="universal">.mercat text{font-family:'Google Sans',Roboto,Arial,sans-serif;fill:var(--m-text);dominant-baseline:central}.mercat .m-node .m-shape{fill:var(--m-node-fill);stroke:var(--m-node-stroke);stroke-width:1.5px}.mercat .m-edge .m-path{fill:none;stroke:var(--m-line);stroke-width:1.5px}.mercat .m-edge--dashed .m-path,.mercat .m-edge--dashed{stroke-dasharray:5 4}.mercat .m-edge-label .m-shape{fill:var(--m-pill-bg);stroke:var(--m-pill-border);stroke-width:1px}.mercat .m-edge-label .m-label{fill:var(--m-text-sec)}.mercat .m-note .m-shape{fill:var(--m-note-fill);stroke:var(--m-note-stroke);stroke-width:1px}.mercat .m-note .m-shape-note-fold{fill:none;stroke:var(--m-note-stroke);stroke-width:1px}.mercat .m-note .m-label{fill:var(--m-note-text)}.mercat .t-label{font-size:13px;font-weight:500}.mercat .t-edge{font-size:11px;font-weight:400}.mercat .t-caption{font-size:10px;font-weight:500}</style>
  <style data-mercat-style="theme-light">#md316f9__root{--m-bg:#ffffff;--m-text:#1f1f1f;--m-text-sec:#797979;--m-line:#545454;--m-node-fill:#f8f9fa;--m-node-stroke:#747775;--m-pill-bg:#fbfbfb;--m-pill-border:#d7d7d7;--m-note-fill:#fef9e7;--m-note-stroke:#f39c12;--m-note-text:#1f1f1f}</style>
  <style data-mercat-style="theme-dark">#md316f9__root.dark{--m-bg:#1f1f1f;--m-text:#e3e3e3;--m-text-sec:#959595;--m-line:#bfbfbf;--m-node-fill:#2d2e30;--m-node-stroke:#8e918f;--m-pill-bg:#232323;--m-pill-border:#424242;--m-note-fill:#69550d;--m-note-stroke:#f39c12;--m-note-text:#e3e3e3}</style>
  <style data-mercat-style="type">#md316f9__root .seq-actor-icon-bg{fill:none;stroke:var(--m-line);stroke-width:1.5px}#md316f9__root .seq-actor-icon-line{fill:none;stroke:var(--m-line);stroke-width:1.5px}#md316f9__root .seq-lifeline&gt;.m-path{fill:none;stroke:var(--m-line);stroke-width:0.75px;stroke-dasharray:6 4}#md316f9__root .seq-number-bg{fill:var(--m-line);stroke:var(--m-bg);stroke-width:1px}#md316f9__root .seq-number{fill:var(--m-bg)}</style>
  <g class="mercat mercat-sequence">
    <defs>
      <marker id="md316f9__mk-arrow" refX="9.45" refY="3.4" markerWidth="10.8" markerHeight="6.8" markerUnits="userSpaceOnUse" orient="auto-start-reverse">
        <path d="M 0 0 L 10.8 3.4 L 0 6.8 Z" class="m-marker" fill="var(--m-line)" stroke="none"/>
      </marker>
    </defs>
    <g>
      <g class="seq-lifeline">
        <line x1="106.34" y1="109.35" x2="106.34" y2="1127.15" class="m-path"/>
      </g>
      <g class="seq-lifeline">
        <line x1="659.22" y1="70" x2="659.22" y2="1127.15" class="m-path"/>
      </g>
      <g class="seq-lifeline">
        <line x1="1101.1" y1="70" x2="1101.1" y2="1127.15" class="m-path"/>
      </g>
      <g class="seq-lifeline">
        <line x1="1497.65" y1="70" x2="1497.65" y2="1127.15" class="m-path"/>
      </g>
      <g class="seq-lifeline">
        <line x1="2199" y1="70" x2="2199" y2="1127.15" class="m-path"/>
      </g>
      <g class="seq-lifeline">
        <line x1="2552.94" y1="70" x2="2552.94" y2="1127.15" class="m-path"/>
      </g>
      <g class="seq-lifeline">
        <line x1="2782.12" y1="70" x2="2782.12" y2="1127.15" class="m-path"/>
      </g>
      <g class="m-node m-edge" id="md316f9__edge__Client__Edge__0" data-role="connector">
        <path d="M 106.34 213.25 L 659.22 213.25" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="382.78" y="193.95" class="m-label t-edge" text-anchor="middle"><tspan x="382.78" dy="-7.15px">1. POST /pay + Idempotency-Key</tspan><tspan x="382.78" dy="14.3px">HTTPS/443 (TLS 1.3 | ELBSecurityPolicy-TLS13)</tspan></text>
        </g>
        <g class="seq-number-badge">
          <circle cx="106.34" cy="213.25" r="9" class="seq-number-bg"/>
          <text x="106.34" y="213.25" class="m-label seq-number t-caption" text-anchor="middle">1</text>
        </g>
      </g>
      <g class="m-node m-edge" id="md316f9__edge__Edge__EC2__0" data-role="connector">
        <path d="M 659.22 347.5 L 1101.1 347.5" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="880.16" y="328.2" class="m-label t-edge" text-anchor="middle"><tspan x="880.16" dy="-7.15px">2a. Forward Request (HTTP/80 -&gt; Local Vault Agent)</tspan><tspan x="880.16" dy="14.3px">alb-sg -&gt; private-sg</tspan></text>
        </g>
        <g class="seq-number-badge">
          <circle cx="659.22" cy="347.5" r="9" class="seq-number-bg"/>
          <text x="659.22" y="347.5" class="m-label seq-number t-caption" text-anchor="middle">2</text>
        </g>
      </g>
      <g class="m-node m-edge" id="md316f9__edge__EC2__Vault__0" data-role="connector">
        <path d="M 1101.1 405.1 L 1497.65 405.1" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="1299.37" y="385.8" class="m-label t-edge" text-anchor="middle"><tspan x="1299.37" dy="-7.15px">2b. EC2 Vault Agent AWS IAM Auth + mTLS Handshake</tspan><tspan x="1299.37" dy="14.3px">HTTPS/8200 (gRPC / mTLS X.509)</tspan></text>
        </g>
        <g class="seq-number-badge">
          <circle cx="1101.1" cy="405.1" r="9" class="seq-number-bg"/>
          <text x="1101.1" y="405.1" class="m-label seq-number t-caption" text-anchor="middle">3</text>
        </g>
      </g>
      <g class="m-node m-edge" id="md316f9__edge__Vault__KMS__0" data-role="connector">
        <path d="M 1497.65 494.75 L 2199 494.75" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="1848.32" y="475.45" class="m-label t-edge" text-anchor="middle"><tspan x="1848.32" dy="-7.15px">3a. Unseal &amp; Envelope Key Request</tspan><tspan x="1848.32" dy="14.3px">HTTPS/443 AWS PrivateLink (CMK: alias/pci-vault-cmk)</tspan></text>
        </g>
        <g class="seq-number-badge">
          <circle cx="1497.65" cy="494.75" r="9" class="seq-number-bg"/>
          <text x="1497.65" y="494.75" class="m-label seq-number t-caption" text-anchor="middle">4</text>
        </g>
      </g>
      <g class="m-node m-edge m-edge--dashed" id="md316f9__edge__KMS__Vault__0" data-role="connector">
        <path d="M 2199 552.35 L 1497.65 552.35" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="1848.32" y="533.05" class="m-label t-edge" text-anchor="middle"><tspan x="1848.32" dy="-7.15px">3b. Return Data Encryption Key (DEK)</tspan><tspan x="1848.32" dy="14.3px">HTTPS/443 AWS PrivateLink</tspan></text>
        </g>
        <g class="seq-number-badge">
          <circle cx="2199" cy="552.35" r="9" class="seq-number-bg"/>
          <text x="2199" y="552.35" class="m-label seq-number t-caption" text-anchor="middle">5</text>
        </g>
      </g>
      <g class="m-node m-edge m-edge--dashed" id="md316f9__edge__Vault__EC2__0" data-role="connector">
        <path d="M 1497.65 609.95 L 1101.1 609.95" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="1299.37" y="590.65" class="m-label t-edge" text-anchor="middle"><tspan x="1299.37" dy="-7.15px">3c. Inject Dynamic DB Lease into /etc/app/db-creds.env</tspan><tspan x="1299.37" dy="14.3px">(Zero Hardcoded Passwords | TTL: 15m)</tspan></text>
        </g>
        <g class="seq-number-badge">
          <circle cx="1497.65" cy="609.95" r="9" class="seq-number-bg"/>
          <text x="1497.65" y="609.95" class="m-label seq-number t-caption" text-anchor="middle">6</text>
        </g>
      </g>
      <g class="m-node m-edge" id="md316f9__edge__Vault__Vault__0" data-role="connector">
        <path d="M 1497.65 666 L 1521.65 666 A 6 6 0 0 1 1527.65 672 L 1527.65 690 A 6 6 0 0 1 1521.65 696 L 1497.65 696" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="1535.65" y="681" class="m-label t-edge" text-anchor="start"><tspan x="1535.65" dy="-7.15px">4. Encrypt PAN via Vault Transit Engine (AES-256-GCM)</tspan><tspan x="1535.65" dy="14.3px">Generate Non-Sensitive Token (tok_live_xxx)</tspan></text>
        </g>
        <g class="seq-number-badge">
          <circle cx="1497.65" cy="666" r="9" class="seq-number-bg"/>
          <text x="1497.65" y="666" class="m-label seq-number t-caption" text-anchor="middle">7</text>
        </g>
      </g>
      <g class="m-node m-edge" id="md316f9__edge__Vault__Cache__0" data-role="connector">
        <path d="M 1497.65 784.95 L 2552.94 784.95" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="1848.32" y="765.65" class="m-label t-edge" text-anchor="middle"><tspan x="1848.32" dy="-7.15px">5. Conditional Check &amp; Lock (Idempotency-Key)</tspan><tspan x="1848.32" dy="14.3px">HTTPS/443 AWS PrivateLink (Encrypted via CMK: alias/pci-cache-cmk)</tspan></text>
        </g>
        <g class="seq-number-badge">
          <circle cx="1497.65" cy="784.95" r="9" class="seq-number-bg"/>
          <text x="1497.65" y="784.95" class="m-label seq-number t-caption" text-anchor="middle">8</text>
        </g>
      </g>
      <g class="m-node m-edge m-edge--dashed" id="md316f9__edge__Cache__Vault__0" data-role="connector">
        <path d="M 2552.94 828.25 L 1497.65 828.25" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="2375.97" y="816.1" class="m-label t-edge" text-anchor="middle">Key New -&gt; Lock Acquired (Status: IN_PROGRESS)</text>
        </g>
        <g class="seq-number-badge">
          <circle cx="2552.94" cy="828.25" r="9" class="seq-number-bg"/>
          <text x="2552.94" y="828.25" class="m-label seq-number t-caption" text-anchor="middle">9</text>
        </g>
      </g>
      <g class="m-node m-edge" id="md316f9__edge__EC2__DB__0" data-role="connector">
        <path d="M 1101.1 917.9 L 2782.12 917.9" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="1299.37" y="898.6" class="m-label t-edge" text-anchor="middle"><tspan x="1299.37" dy="-7.15px">6a. INSERT Tokenized Txn Using Dynamic Vault DB Creds</tspan><tspan x="1299.37" dy="14.3px">MySQL/3306 (TLS 1.2+ Forced | private-sg -&gt; db-sg)</tspan></text>
        </g>
        <g class="seq-number-badge">
          <circle cx="1101.1" cy="917.9" r="9" class="seq-number-bg"/>
          <text x="1101.1" y="917.9" class="m-label seq-number t-caption" text-anchor="middle">10</text>
        </g>
      </g>
      <g class="m-node m-edge m-edge--dashed" id="md316f9__edge__DB__EC2__0" data-role="connector">
        <path d="M 2782.12 1007.55 L 1101.1 1007.55" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="2667.53" y="995.4" class="m-label t-edge" text-anchor="middle">6b. Commit Confirmed (Txn ID)</text>
        </g>
        <g class="seq-number-badge">
          <circle cx="2782.12" cy="1007.55" r="9" class="seq-number-bg"/>
          <text x="2782.12" y="1007.55" class="m-label seq-number t-caption" text-anchor="middle">11</text>
        </g>
      </g>
      <g class="m-node m-edge m-edge--dashed" id="md316f9__edge__EC2__Edge__0" data-role="connector">
        <path d="M 1101.1 1050.85 L 659.22 1050.85" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="880.16" y="1038.7" class="m-label t-edge" text-anchor="middle">HTTP 200 OK (Tokenized Receipt)</text>
        </g>
        <g class="seq-number-badge">
          <circle cx="1101.1" cy="1050.85" r="9" class="seq-number-bg"/>
          <text x="1101.1" y="1050.85" class="m-label seq-number t-caption" text-anchor="middle">12</text>
        </g>
      </g>
      <g class="m-node m-edge m-edge--dashed" id="md316f9__edge__Edge__Client__0" data-role="connector">
        <path d="M 659.22 1094.15 L 106.34 1094.15" class="m-path" marker-end="url(#md316f9__mk-arrow)"/>
        <g class="m-edge-label">
          <text x="382.78" y="1082" class="m-label t-edge" text-anchor="middle">HTTPS/443 (TLS 1.3) Payment Approved</text>
        </g>
        <g class="seq-number-badge">
          <circle cx="659.22" cy="1094.15" r="9" class="seq-number-bg"/>
          <text x="659.22" y="1094.15" class="m-label seq-number t-caption" text-anchor="middle">13</text>
        </g>
      </g>
      <g class="m-node m-note m-node--note seq-note" id="md316f9__node__note_5f0" data-role="annotation">
        <polygon points="215.48,129.35 544.82,129.35 550.08,134.61 550.08,155.65 215.48,155.65" class="m-shape"/>
        <polyline points="544.82,129.35 544.82,134.61 550.08,134.61" class="m-shape-note-fold"/>
        <text x="382.78" y="142.5" class="m-label t-edge" text-anchor="middle">UNTRUSTED INGRESS — TLS 1.3 (ACM Wildcard Cert)</text>
      </g>
      <g class="m-node m-note m-node--note seq-note" id="md316f9__node__note_5f1" data-role="annotation">
        <polygon points="669.22,227 847.56,227 855.68,235.12 855.68,267.6 669.22,267.6" class="m-shape"/>
        <polyline points="847.56,227 847.56,235.12 855.68,235.12" class="m-shape-note-fold"/>
        <text x="762.45" y="247.3" class="m-label t-edge" text-anchor="middle"><tspan x="762.45" dy="-7.15px">TLS Terminates at ALB;</tspan><tspan x="762.45" dy="14.3px">WAF inspects OWASP rules</tspan></text>
      </g>
      <g class="m-node m-note m-node--note seq-note" id="md316f9__node__note_5f2" data-role="annotation">
        <polygon points="901.84,271.6 1249.77,271.6 1255.03,276.86 1255.03,297.9 901.84,297.9" class="m-shape"/>
        <polyline points="1249.77,271.6 1249.77,276.86 1255.03,276.86" class="m-shape-note-fold"/>
        <text x="1078.44" y="284.75" class="m-label t-edge" text-anchor="middle">INTERNAL ZERO-TRUST — IAM Auth &amp; mTLS Handshake</text>
      </g>
      <g class="m-node m-note m-node--note seq-note" id="md316f9__node__note_5f3" data-role="annotation">
        <polygon points="1621.82,418.85 2069.57,418.85 2074.83,424.11 2074.83,445.15 1621.82,445.15" class="m-shape"/>
        <polyline points="2069.57,418.85 2069.57,424.11 2074.83,424.11" class="m-shape-note-fold"/>
        <text x="1848.32" y="432" class="m-label t-edge" text-anchor="middle">DYNAMIC CREDENTIALS &amp; CMK LOOKUP — AWS PrivateLink (No Internet)</text>
      </g>
      <g class="m-node m-note m-node--note seq-note" id="md316f9__node__note_5f4" data-role="annotation">
        <polygon points="1358.09,623.7 1631.95,623.7 1637.21,628.96 1637.21,650 1358.09,650" class="m-shape"/>
        <polyline points="1631.95,623.7 1631.95,628.96 1637.21,628.96" class="m-shape-note-fold"/>
        <text x="1497.65" y="636.85" class="m-label t-edge" text-anchor="middle">TOKENIZATION — PAN Never Hits App/Logs</text>
      </g>
      <g class="m-node m-note m-node--note seq-note" id="md316f9__node__note_5f5" data-role="annotation">
        <polygon points="1860,709.05 2185.33,709.05 2190.59,714.31 2190.59,735.35 1860,735.35" class="m-shape"/>
        <polyline points="2185.33,709.05 2185.33,714.31 2190.59,714.31" class="m-shape-note-fold"/>
        <text x="2025.3" y="722.2" class="m-label t-edge" text-anchor="middle">IDEMPOTENCY GUARD — Prevent Duplicate Charges</text>
      </g>
      <g class="m-node m-note m-node--note seq-note" id="md316f9__node__note_5f6" data-role="annotation">
        <polygon points="1967.69,842 2306.82,842 2312.08,847.26 2312.08,868.3 1967.69,868.3" class="m-shape"/>
        <polyline points="2306.82,842 2306.82,847.26 2312.08,847.26" class="m-shape-note-fold"/>
        <text x="2139.89" y="855.15" class="m-label t-edge" text-anchor="middle">ENCRYPTED CDE WRITE — Isolated Subnets (10.1.11.0/24)</text>
      </g>
      <g class="m-node m-note m-node--note seq-note" id="md316f9__node__note_5f7" data-role="annotation">
        <polygon points="2792.12,931.65 3045.46,931.65 3053.58,939.77 3053.58,972.25 2792.12,972.25" class="m-shape"/>
        <polyline points="3045.46,931.65 3045.46,939.77 3053.58,939.77" class="m-shape-note-fold"/>
        <text x="2922.85" y="951.95" class="m-label t-edge" text-anchor="middle"><tspan x="2922.85" dy="-7.15px">Storage &amp; Backups Encrypted at Rest via</tspan><tspan x="2922.85" dy="14.3px">CMK: alias/pci-rds-cmk (AWS KMS)</tspan></text>
      </g>
      <g class="m-node m-node--actor seq-actor" id="md316f9__node__Client" data-role="actor">
        <circle cx="106.34" cy="50" r="13.5" class="m-shape seq-actor-icon-bg"/>
        <circle cx="106.34" cy="47" r="4.5" class="m-path seq-actor-icon-line"/>
        <path d="M 96.78 59.53 C 98.97 57.56, 102.44 56, 106.34 56 C 110.24 56, 113.7 57.56, 115.89 59.53" class="m-path seq-actor-icon-line"/>
        <text x="106.34" y="92.45" class="m-label t-label" text-anchor="middle"><tspan x="106.34" dy="-8.45px">External Client</tspan><tspan x="106.34" dy="16.9px">(Untrusted Zone)</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor" id="md316f9__node__Edge" data-role="actor">
        <rect x="560.08" y="30" width="198.29" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="659.22" y="50" class="m-label t-label" text-anchor="middle"><tspan x="659.22" dy="-8.45px">AWS WAFv2 (alb-waf) &amp;</tspan><tspan x="659.22" dy="16.9px">ALB (HR-alb)</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor" id="md316f9__node__EC2" data-role="actor">
        <rect x="969.82" y="30" width="262.55" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="1101.1" y="50" class="m-label t-label" text-anchor="middle"><tspan x="1101.1" dy="-8.45px">App Tier EC2 + Vault Agent</tspan><tspan x="1101.1" dy="16.9px">(HR-private-asg) [Compute Zone]</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor" id="md316f9__node__Vault" data-role="actor">
        <rect x="1383.48" y="30" width="228.34" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="1497.65" y="50" class="m-label t-label" text-anchor="middle"><tspan x="1497.65" dy="-8.45px">HashiCorp Vault Server</tspan><tspan x="1497.65" dy="16.9px">(Central Module) [PCI Zone]</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor" id="md316f9__node__KMS" data-role="actor">
        <rect x="2088.67" y="30" width="220.65" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="2199" y="50" class="m-label t-label" text-anchor="middle"><tspan x="2199" dy="-8.45px">AWS KMS CMKs</tspan><tspan x="2199" dy="16.9px">(Vault, Cache &amp; RDS Keys)</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor" id="md316f9__node__Cache" data-role="actor">
        <rect x="2466.31" y="30" width="173.27" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="2552.94" y="50" class="m-label t-label" text-anchor="middle"><tspan x="2552.94" dy="-8.45px">Idempotency Store</tspan><tspan x="2552.94" dy="16.9px">(DynamoDB / Redis)</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor" id="md316f9__node__DB" data-role="actor">
        <rect x="2679.57" y="30" width="205.09" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="2782.12" y="50" class="m-label t-label" text-anchor="middle"><tspan x="2782.12" dy="-8.45px">RDS MySQL 8.0</tspan><tspan x="2782.12" dy="16.9px">(webapp-db) [CDE Zone]</tspan></text>
      </g>
      <g class="m-node m-node--actor seq-actor">
        <circle cx="106.34" cy="1147.15" r="13.5" class="m-shape seq-actor-icon-bg"/>
        <circle cx="106.34" cy="1144.15" r="4.5" class="m-path seq-actor-icon-line"/>
        <path d="M 96.78 1156.68 C 98.97 1154.71, 102.44 1153.15, 106.34 1153.15 C 110.24 1153.15, 113.7 1154.71, 115.89 1156.68" class="m-path seq-actor-icon-line"/>
        <text x="106.34" y="1189.6" class="m-label t-label" text-anchor="middle"><tspan x="106.34" dy="-8.45px">External Client</tspan><tspan x="106.34" dy="16.9px">(Untrusted Zone)</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor">
        <rect x="560.08" y="1127.15" width="198.29" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="659.22" y="1147.15" class="m-label t-label" text-anchor="middle"><tspan x="659.22" dy="-8.45px">AWS WAFv2 (alb-waf) &amp;</tspan><tspan x="659.22" dy="16.9px">ALB (HR-alb)</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor">
        <rect x="969.82" y="1127.15" width="262.55" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="1101.1" y="1147.15" class="m-label t-label" text-anchor="middle"><tspan x="1101.1" dy="-8.45px">App Tier EC2 + Vault Agent</tspan><tspan x="1101.1" dy="16.9px">(HR-private-asg) [Compute Zone]</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor">
        <rect x="1383.48" y="1127.15" width="228.34" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="1497.65" y="1147.15" class="m-label t-label" text-anchor="middle"><tspan x="1497.65" dy="-8.45px">HashiCorp Vault Server</tspan><tspan x="1497.65" dy="16.9px">(Central Module) [PCI Zone]</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor">
        <rect x="2088.67" y="1127.15" width="220.65" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="2199" y="1147.15" class="m-label t-label" text-anchor="middle"><tspan x="2199" dy="-8.45px">AWS KMS CMKs</tspan><tspan x="2199" dy="16.9px">(Vault, Cache &amp; RDS Keys)</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor">
        <rect x="2466.31" y="1127.15" width="173.27" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="2552.94" y="1147.15" class="m-label t-label" text-anchor="middle"><tspan x="2552.94" dy="-8.45px">Idempotency Store</tspan><tspan x="2552.94" dy="16.9px">(DynamoDB / Redis)</tspan></text>
      </g>
      <g class="m-node m-node--round-rect seq-actor">
        <rect x="2679.57" y="1127.15" width="205.09" height="40" rx="4" ry="4" class="m-shape"/>
        <text x="2782.12" y="1147.15" class="m-label t-label" text-anchor="middle"><tspan x="2782.12" dy="-8.45px">RDS MySQL 8.0</tspan><tspan x="2782.12" dy="16.9px">(webapp-db) [CDE Zone]</tspan></text>
      </g>
    </g>
  </g>
</svg>

<img width="3083" height="1236" alt="diagram-2" src="https://github.com/user-attachments/assets/cb6d7175-a9ff-4fe9-8dd8-8df04ecc281d" />


• 3. Architectural Trade-offs (Engineering Judgment): 3–4 blunt bullets explaining why you chose each design over alternatives (e.g., EC2/ASG over EKS to avoid control-plane cost/overhead, single NAT Gateway for sandbox FinOps vs. Multi-AZ NAT in prod, SSM Session Manager over bastion hosts).
• 4. Zero-Trust Security & CI/CD Guardrails: Keyless GitHub Actions OIDC authentication (no static AWS keys), Security Group chaining (ALB → App → DB with no 0.0.0.0/0 internal rules), KMS/Secrets Manager encryption, S3 remote state locking, and automated PR plan + tfsec gates.
• 5. Honest Production Gaps & Limitations: Explicitly stating what was scoped out to control personal AWS sandbox costs (e.g., no AWS WAF, single NAT Gateway egress, no Route53/ACM custom domain, basic CloudWatch metrics instead of centralized alerting) and what would be added for enterprise production.





# Enterprise AWS Payment Infrastructure & Zero-Trust Governance

## 1. Network & Trust Boundaries

```mermaid
%%{init: {'theme': 'base', 'themeVariables': { 'background': '#ffffff', 'mainBkg': '#ffffff', 'lineColor': '#334155', 'textColor': '#0f172a', 'edgeLabelBackground': '#ffffff', 'fontSize': '16px' }}}%%
flowchart TD
    classDef untrusted fill:#f3f4f6,stroke:#4b5563,stroke-width:2px,color:#111827
    classDef compute fill:#eff6ff,stroke:#2563eb,stroke-width:2px,color:#1e3a8a
    classDef pci fill:#fef2f2,stroke:#dc2626,stroke-width:3px,stroke-dasharray: 6 4,color:#7f1d1d
    classDef governance fill:#f5f3ff,stroke:#7c3aed,stroke-width:2px,color:#4c1d95
    classDef kms fill:#fff7ed,stroke:#ea580c,stroke-width:2px,color:#7c2d12

    subgraph OrgLZ["AWS ORGANIZATIONS & LANDING ZONE (SCP Guardrails)"]
        direction TB
        Mgmt["Management Acct: SCP Guardrails (Deny Root, Enforce KMS)"]:::governance
        Shared["Shared Services Acct: Module Library + Vault Server [mod: vault]"]:::pci
        Audit["Log Archive & Security Accts: Org CloudTrail / CIS [mod: observability]"]:::governance
    end

    subgraph Edge["UNTRUSTED EDGE INGRESS"]
        direction TB
        Client(("External Client")):::untrusted
        R53["Route 53: apps.tomarinfralab.click"]:::untrusted
        WAF["AWS WAFv2 (alb-waf) + ACM TLS 1.3 [mod: acm]"]:::untrusted
    end

    subgraph VPC["WORKLOAD VPC: HR-VPC 10.1.0.0/16 [mod: vpc] (Dev | Stage | Prod)"]
        direction TB
        IGW["Internet Gateway [mod: vpc]"]:::untrusted

        subgraph Pub["Public Subnets 10.1.1.0/24 & 10.1.2.0/24 [mod: vpc]"]
            direction TB
            ALB["ALB (HR-alb) [mod: alb | mod: alb_sg]"]:::untrusted
            NAT["NAT Gateway + EIP [mod: vpc]"]:::untrusted
        end

        subgraph App["Private App Tier 10.1.3.0/24 & 10.1.4.0/24 [mod: vpc]"]
            direction TB
            ASG["Private ASG (HR-private-asg) [mod: private_ec2 | mod: private_sg]<br/>EC2 + Vault Agent | EBS KMS CMK"]:::compute
        end

        subgraph PCI["PCI-DSS SCOPE BOUNDARY (CDE & Secret Isolation)"]
            direction TB
            Vault["HashiCorp Vault Server [mod: vault]<br/>Dynamic DB Creds + Transit Tokenization"]:::pci
            KMS["AWS KMS CMKs [mod: kms]<br/>(pci-vault-cmk | pci-rds-cmk | pci-ebs-cmk)"]:::kms
            VPCE["AWS PrivateLink Endpoints [mod: vpc]<br/>(KMS, SSM, CloudWatch - No Internet)"]:::kms

            subgraph CDE["Isolated CDE DB Subnets 10.1.11.0/24 & 10.1.12.0/24 (Zero Internet)"]
                RDS[("RDS MySQL 8.0 (webapp-db) [mod: rdsdb | mod: db_sg]<br/>KMS CMK Encrypted | Dynamic Vault Lease")]:::pci
            end
        end
    end

    Mgmt -.->|"SCPs"| VPC
    Shared -.->|"Shared Modules"| VPC

    Client -->|"1. DNS (53)"| R53
    Client -->|"2. HTTPS/443 TLS 1.3"| WAF
    WAF -->|"3. Inspected HTTPS/443"| IGW
    IGW -->|"4. HTTPS/443"| ALB
    ALB -->|"5. HTTP/80 (alb-sg -> private-sg)"| ASG

    ASG -->|"6. IAM Auth + mTLS (HTTPS/8200)"| Vault
    Vault -->|"7. Unseal & Keys (HTTPS/443 PrivateLink)"| KMS
    Vault -.->|"8. Rotate DB Creds (MySQL/3306 TLS)"| RDS
    ASG -->|"9. MySQL/3306 (TLS + Dynamic Creds)"| RDS

    ASG -->|"10. Egress HTTPS/443"| NAT -->|"HTTPS/443"| IGW
    ASG -->|"11. SSM & Logs (PrivateLink)"| VPCE
    VPC -.->|"12. Org Audit Logs"| Audit

    style VPC fill:#ffffff,stroke:#334155,stroke-width:2px
    style OrgLZ fill:#f5f3ff,stroke:#7c3aed,stroke-width:2px
    style Edge fill:#f9fafb,stroke:#6b7280,stroke-width:2px
    style Pub fill:#f3f4f6,stroke:#6b7280,stroke-width:2px
    style App fill:#dbeafe,stroke:#2563eb,stroke-width:2px
    style PCI fill:#fff1f2,stroke:#dc2626,stroke-width:4px,stroke-dasharray: 8 5
    style CDE fill:#ffe4e6,stroke:#b91c1c,stroke-width:2px
```

---

## 2. Transaction & Encryption Flow

```mermaid
%%{init: {'theme': 'base', 'themeVariables': { 'background': '#ffffff', 'mainBkg': '#ffffff', 'lineColor': '#334155', 'textColor': '#0f172a', 'edgeLabelBackground': '#ffffff', 'fontSize': '15px' }}}%%
sequenceDiagram
    autonumber
    actor Client as External Client
    participant Edge as WAFv2 & ALB (TLS 1.3)
    participant EC2 as App EC2 + Vault Agent
    participant Vault as Vault Server [mod: vault]
    participant KMS as AWS KMS CMKs [mod: kms]
    participant Cache as Idempotency Store
    participant DB as RDS MySQL [mod: rdsdb]

    Client->>Edge: 1. POST /pay + Idempotency-Key (HTTPS/443 TLS 1.3)
    Note right of Edge: TLS Terminates at ALB; WAF inspects OWASP rules
    Edge->>EC2: 2a. Forward Request (HTTP/80 alb-sg -> private-sg)
    EC2->>Vault: 2b. AWS IAM Auth + mTLS Handshake (HTTPS/8200)
    Vault->>KMS: 3a. Unseal & Envelope Key (HTTPS/443 PrivateLink)
    KMS-->>Vault: 3b. Return DEK (CMK: alias/pci-vault-cmk)
    Vault-->>EC2: 3c. Inject Dynamic DB Lease (Zero Hardcoded Passwords)
    Vault->>Vault: 4. Tokenize PAN via Vault Transit (AES-256-GCM)
    Vault->>Cache: 5. Conditional Lock Idempotency-Key (KMS CMK)
    Cache-->>Vault: Lock Acquired
    EC2->>DB: 6a. INSERT Tokenized Txn (MySQL/3306 TLS + Dynamic Lease)
    Note right of DB: Storage Encrypted via CMK: alias/pci-rds-cmk
    DB-->>EC2: 6b. Commit Confirmed
    EC2-->>Edge: HTTP 200 OK
    Edge-->>Client: HTTPS/443 Payment Approved
```

---

## 3. Zero-Trust CI/CD Pipeline

```mermaid
%%{init: {'theme': 'base', 'themeVariables': { 'background': '#ffffff', 'mainBkg': '#ffffff', 'lineColor': '#334155', 'textColor': '#0f172a', 'edgeLabelBackground': '#ffffff', 'fontSize': '16px' }}}%%
flowchart TD
    classDef untrusted fill:#f3f4f6,stroke:#4b5563,stroke-width:2px,color:#111827
    classDef cicd fill:#eff6ff,stroke:#2563eb,stroke-width:2px,color:#1e3a8a
    classDef env fill:#ecfeff,stroke:#0891b2,stroke-width:2px,color:#164e63
    classDef breakglass fill:#fff7ed,stroke:#ea580c,stroke-width:2px,color:#7c2d12
    classDef audit fill:#fef2f2,stroke:#dc2626,stroke-width:3px,stroke-dasharray: 6 4,color:#7f1d1d

    subgraph VCS["GITHUB SOURCE & SHARED MODULE LIBRARY"]
        direction TB
        Eng(("Platform Engineer (PR & Manual Dispatch)")):::untrusted
        ModLib["Shared Services Module Library<br/>(vpc | alb | acm | sg | ec2 | rdsdb | vault | observability)"]:::cicd
        EnvDirs["workloads/envs/ (dev.tfvars | stage.tfvars | prod.tfvars)"]:::env
    end

    subgraph Pipelines["GITHUB ACTIONS TERRAFORM PIPELINES (v1.13.5 + OIDC JWT)"]
        direction TB
        WF1["1. Workload CI - Plan (PR -> main)<br/>fmt + tflint + Trivy + Checkov + OPA Conftest (tfplan.json)"]:::cicd
        WF2["2. Terraform AWS CD (Push -> main)<br/>terraform apply -auto-approve (dev | stage | prod)"]:::cicd
        WF3["3. Drift Detection (Cron Sunday 06:00 UTC)<br/>terraform plan -detailed-exitcode (Exit 2 -> SNS)"]:::cicd
        WF4["4. aws-lz-state-rm-Manual (workflow_dispatch)<br/>Audited state-rm & destroy-all (dev | stage | prod)"]:::breakglass
    end

    subgraph LandingZone["AWS ORGANIZATIONS LANDING ZONE (SCP Guardrails)"]
        direction TB
        OIDC["AWS IAM OIDC Provider (STS AssumeRoleWithWebIdentity | 15m TTL)"]:::cicd
        TFState[("S3 Remote State + Lock (workloads/dev|stage|prod/terraform.tfstate)")]:::cicd
        TargetAccts["Target Workload Accounts: Dev | Stage | Prod"]:::env

        subgraph AuditCore["Core Security & Log Archive Accounts (PCI-DSS Req 10)"]
            direction TB
            SNS["SNS Drift Topic (DRIFT_SNS_TOPIC_ARN -> Email)"]:::audit
            AuditVault[("Org CloudTrail + /cis/cloudtrail + Immutable S3 Object Lock")]:::audit
        end
    end

    ModLib -->|"1. Pinned module.* Refs"| EnvDirs
    Eng -->|"2. PR / Merge / Dispatch"| EnvDirs
    EnvDirs -->|"3. dorny/paths-filter"| WF1 & WF2 & WF3 & WF4
    WF1 & WF2 & WF3 & WF4 -->|"4. OIDC JWT -> STS Creds (TLS 1.3)"| OIDC
    OIDC -->|"5. Read/Lock State"| TFState
    WF2 -->|"6. Provision Infra"| TargetAccts
    WF4 -.->|"7. Break-Glass State/Destroy"| TargetAccts
    WF3 -->|"8. Exit Code 2"| SNS
    TargetAccts -.->|"9. All API Events"| AuditVault

    style VCS fill:#f9fafb,stroke:#6b7280,stroke-width:2px
    style Pipelines fill:#eff6ff,stroke:#2563eb,stroke-width:2px
    style LandingZone fill:#f5f3ff,stroke:#7c3aed,stroke-width:2px
    style AuditCore fill:#fff1f2,stroke:#dc2626,stroke-width:4px,stroke-dasharray: 8 5
```

---

## Symbolic Module & Pipeline Reference

| Symbolic Tag / Workflow | Source / Trigger | Security & Governance Role |
| :--- | :--- | :--- |
| **`[mod: vpc]`** | `module.vpc-dev` (Shared Library) | Multi-AZ VPC (`10.1.0.0/16`), Public/Private/Isolated CDE Subnets, IGW, NAT, PrivateLink |
| **`[mod: alb]` / `[mod: acm]`** | `module.alb`, `module.acm` | TLS 1.3 termination (`*.tomarinfralab.click`), HTTP->HTTPS redirect, WAFv2 protection |
| **`[mod: private_ec2]` / `[mod: vault]`** | `module.private_ec2`, Shared Vault | Auto Scaling EC2 instances bootstrapped with Vault Agent for dynamic DB leases |
| **`[mod: rdsdb]` / `[mod: kms]`** | `module.rdsdb`, KMS CMKs | Isolated MySQL 8.0 (`webapp-db`) with zero internet route and CMK encryption |
| **`[mod: observability]`** | `module.observability` | `/cis/cloudtrail` log group, 12 CIS Benchmark metric alarms, Synthetics Canary |
| **`Workload CI - Plan`** | `pull_request` -> `main` | Enforces `fmt`, `tflint`, `trivy`, `checkov`, and OPA `conftest` on `tfplan.json` |
| **`Terraform AWS CD`** | `push` -> `main` | OIDC-authenticated `terraform apply` across `dev`, `stage`, and `prod` |
| **`Workload CI - Drift Detection`** | Weekly `cron` + `workflow_dispatch` | Runs `-detailed-exitcode` and alerts `DRIFT_SNS_TOPIC_ARN` on drift |
| **`aws-lz-state-rm-Manual`** | `workflow_dispatch` | Audited break-glass `state-rm` and `destroy-all` across environments |







**Stack:** Terraform ~> 1.13 · AWS Provider ~> 6.20 · Vault Provider ~> 5.0 
