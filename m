Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172019;
	b=u8hC+3rDLaITxpM8gPOy1SYHYEiYlcKh6SjOC7YfnAFhkj7uRVvnoB1VizNa9uKJjVYL
	 RCt4S6wDoQUm5LGZBx0aEI5dyGdvZacLB6OgD7KbJ22IFNdkf1k0vIzY6XwB0t32r9ozQ
	 ueJsOaaivmYz+QwYTq2lG8cBn9othEqjr2JPakD9a8NsTDJlp5qDaUS7yebA6Lhi6ll+2
	 10fFEG96SC6PrQtwi8y8IhIxriHwDV/6B1YGLXTVlJEGhFu5b8uB7RdQnWgeHW32Inoia
	 iVd0C5JydBoV50PHaUDTnWdLva1dnrscK/Y0KkPxezWivn9Lk9P65pGJxUhKd35EZ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2QKx4qxrU9yMcBPcsh/FMuZsgvFum41qsAx/MDe4nd8=;
	b=Rr7wLdkZMI9gDaiYVoiHyC7qA6I3PvGvDkP4JpOOxuwgT+MWozaemfJ5DZmhSI72CIrY
	 EQQjl88a51Qv7BrgZ0baCIQSaU4lrfxj14itopLTjcXzG4v7h+ZN6M5NR6Ia3UnjctZwS
	 DMoYiPxo+/pVw/dnh+eyPoKJGmLHOp7d2HkRv57TfUYLr2148JjhDL6bOKx1+D/Kfw8vg
	 JrTrZUebYIQAnfCjLQlhjwKyjZRSJPetyVHZuqnQ469nhcXQACehH+jiER8NrAvK5K/8o
	 anw6rOW0LYVujZ5gamvWM/k4hG9WZc6/ynj1wWmGFglEvdOIhmO96oHBp4HU9pXH7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXODR1Sk;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2092C60A6F57
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2092C60A6F57
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXODR1Sk
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dab94dc3e7so24694327b6e.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172018; x=1796776818; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2QKx4qxrU9yMcBPcsh/FMuZsgvFum41qsAx/MDe4nd8=;
        b=bXODR1SkMgCYef1NdeF0xpfT76SdJwCGbXTEqX0haFS3BoAHimCbFcMpvADgvQszYR
         YsJi1YS524Ebo0WfIEcsgif4rL+xy/kTl0c2T4+k5Fla+AZT48Bp/wwHRmz46WvSaSlR
         NWIYOmjVpUyBXWm2A9RL7A0GqsOCqkn9CVfRQXFbMxHw0D0cqLInXKUPWzMsjsn23xDc
         yhgWuOek8qnpmu0It6T6VIn/ps2dOuM3cYfZPmzYvK9l+gih+72sFP8FWCmdKGLAsEPV
         6amHpLDVYQMXsvRLQcv6TdGbN8RdQiVrMDeSG8qBMcOXOA5QIdpN91Aj6vHQ5Mv8fUwL
         7kGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172018; x=1796776818;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2QKx4qxrU9yMcBPcsh/FMuZsgvFum41qsAx/MDe4nd8=;
        b=UFFtLDYztecKn315Zcrwvh2iNrMRfW4HGFRACdKpxpAbV+A533assDJOyY4Y/2rSsC
         Up/fHpzTe8MZhWr+Di9ZPt8g4D2WiJLq0YhkfedhVGZHEEf+qgb+h5iaE5hmcrn/JhZS
         VAg+ebYg24qlPLkStRI2mC7HxO31lFDSMU7t9HYiADhshz6i1dnsvxWfjCJ9lANvPRhz
         cGMT4tKIoygcQ9Mm58ZmHnvq4b1gY1PgV/mUIbLNy9xBI+r1U8wJci6R4NbiYHqXM9AZ
         2tmiv1DCj9I+4KUTnRugwW6ubgwWfnRCXRKIuzDkG1NwZOHMdKWgxEzUMiNNhyQmpyGp
         4q8Q==
X-Forwarded-Encrypted: i=1; AL+hErHzfpoPEAg2Uq4jvkCNWtB7Vqo31LXYXRnSfAckG8K5yUP+A35PXiCTcCHOSLhSeOpuxSeQ40+IKISLyZ4GF1w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eMqc4db1f14TZSyKsvhVCK1QMaAHOHFo8yceZ3xXzvoXvJdIk
	Y/ZsO/kP9BvYzjHTr6rBNt0nD5s7vYag7eKuy/RVu3PlxXLzTCQTvgEnrtEHMud4NKUVeXDRxVB
	56kciKmgCOv5c0Q==
X-Received: from oigs4-n1.prod.google.com ([2002:a05:6808:68c4:10b0:4e4:5217:b276])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:bc9:b0:564:3fe1:2f95 with SMTP id 5614622812f47-57a0c7c26a2mr43062005b6e.56.1796172017946;
 Tue, 01 Dec 2026 16:40:17 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:54 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-18-dmatlack@google.com>
Subject: [PATCH 17/18] selftests/liveupdate: pci: Test ARI Forwarding with pci=noari
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a PCI Live Update test that boots the first kernel with pci=noari,
so that it leaves ARI Forwarding disabled on the root ports. IGB
implements ARI, so the next kernel would normally enable ARI Forwarding
on the root ports above the IGB endpoints, but it must leave it alone
on the root port above the preserved endpoint.

Add a -x option to the test so that it can also check that the next
kernel does enable ARI Forwarding on the root port above the control
endpoint, i.e. that pci=noari took effect.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 .../selftests/liveupdate/pci/luo_pci_test.c   | 35 ++++++++++++++++++-
 .../selftests/liveupdate/pci/noari.vmtest.sh  | 13 +++++++
 2 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/liveupdate/pci/noari.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
index 177562d65e64..4ee6f3a5f307 100644
--- a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
+++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
@@ -10,6 +10,10 @@
  *   -p <path>        Endpoint to preserve.
  *   -c <path>        Optional. Endpoint to bind to the test driver but not
  *                    preserve.
+ *   -x <reg>[,...]   Optional. Registers that must change across the Live
+ *                    Update on bridges above the control endpoint (and not
+ *                    above the preserved endpoint): "ari" for ARI Forwarding
+ *                    Enable.
  *   -m <bdf>         Optional device whose config space is written to mark the
  *                    phases of the test in a QEMU trace of config writes.
  *
@@ -95,6 +99,7 @@ static int nr_before;
 static const char *opt_preserve = "";
 static const char *opt_control = "";
 static const char *opt_marker = "";
+static const char *opt_control_changes = "";
 
 /* strcspn(), which nolibc lacks. */
 static size_t span_until(const char *s, const char *reject)
@@ -112,7 +117,7 @@ static int parse_args(int argc, char *argv[])
 	int stage = 1;
 	int opt;
 
-	while ((opt = getopt(argc, argv, "s:p:c:m:")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:c:x:m:")) != -1) {
 		switch (opt) {
 		case 's':
 			stage = atoi(optarg);
@@ -123,6 +128,9 @@ static int parse_args(int argc, char *argv[])
 		case 'c':
 			opt_control = optarg;
 			break;
+		case 'x':
+			opt_control_changes = optarg;
+			break;
 		case 'm':
 			opt_marker = optarg;
 			break;
@@ -480,6 +488,24 @@ static uint16_t get_status(int fd, const char *bdf)
 
 static int nr_failures;
 
+/* Whether @reg is listed in -x. */
+static bool control_changes(const char *reg)
+{
+	const char *p = opt_control_changes;
+	size_t len;
+
+	while (*p) {
+		len = span_until(p, ",");
+		if (len == strlen(reg) && !strncmp(p, reg, len))
+			return true;
+		p += len;
+		if (*p == ',')
+			p++;
+	}
+
+	return false;
+}
+
 #define check(cond, fmt, ...) do {						\
 	if (!(cond)) {								\
 		ksft_print_msg("FAIL: " fmt "\n", ##__VA_ARGS__);		\
@@ -520,6 +546,13 @@ static void check_devices(const char *when, const struct pci_snapshot *taken)
 				check(!(now.command & PCI_COMMAND_MASTER),
 				      "%s: Bus Master still enabled on control device",
 				      dev->bdf);
+			if (dev->bridge && control_changes("ari")) {
+				check(dev->pcie, "%s: Not a PCIe device", dev->bdf);
+				check(!dev->pcie ||
+				      ((now.devctl2 ^ dev->devctl2) & PCI_EXP_DEVCTL2_ARI),
+				      "%s: ARI Forwarding Enable did not change (DEVCTL2 0x%04x)",
+				      dev->bdf, now.devctl2);
+			}
 			continue;
 		}
 
diff --git a/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh b/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh
new file mode 100644
index 000000000000..f72d8add83be
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Disable ARI in the first kernel only. IGB implements ARI, so the next kernel
+# enables ARI Forwarding on the root port above the control endpoint, but must
+# adopt it (i.e. leave it disabled) on the root port above the preserved
+# endpoint.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_topology_root_ports
+
+TEST_ARGS+=(-x ari)
+TEST_CMDLINE_STAGE1="pci=noari"
-- 
2.56.1.911.g883d8bcb20-goog

