Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273039;
	b=wakryqFwLnVZ8ya2G9OSVHPYAHjJXJm2sRmkz9X35pPVChlzv5v/7Sb1hlDgFDljcIsR
	 r4jcQai+Uo2MdUKreDu4U8LfNEUM9JyOED3q/zDNkQS/82m+nBp7IpRdE6/kY5MISg9E3
	 yW4lhQySI8D53jtrcVoBS9LywejuLw5m/1gLNSGgVeA3P8Cantm79aVVuAAxy3F0U8axm
	 l4Zmxpo00VX9n3IOwBsT0aLilXy8LWU1g104dWqR74+rLnUImxGpbGssFWq7ztj4SuvUZ
	 LWaVOxE0cylVxwkxy/nQkBYAJlxyh+fOhfPfbsJ4aFL8pXHIJyq5W8SXxOPYooNuSog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CJCCg4SW3zIZctAXKKWsXZxumuStXip7YxrD7OY/ge8=;
	b=1yx0ywZDba2iZIvEIRUU32nUbX/kmSUFJf4cxeMtnfLnXS+fA1ES87lyDcx4Q0PNHGNW
	 TGuCx4dpJOXXd+DocWoY7rjqNspgtuzrU2xOi2aCPIrLRIbvqe1i1abvWPlEIEf70zikQ
	 GoxAGcfHMtvuz5MTNFIUvrmt9RGlGeftTV2kzBDgML9o7bdi4bXxATuDK7Vw7lURNiC8n
	 UgtsFFkHl1APBfCVJROEIwaKzwkoheii4ZiNAdg2Lah6QpPtLgrBl8jF9WmtXkYGVU8zE
	 4Yg4IRWBvRDEAj+4zaBT0H88rUC5tx7/1OMEc39AQL7a3hEEbjcoTvaprF8NJMhKUHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AVobyFrR;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5AD606EE53
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5AD606EE53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AVobyFrR
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ad7f06ab4so3594449eaf.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273037; x=1797877837; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJCCg4SW3zIZctAXKKWsXZxumuStXip7YxrD7OY/ge8=;
        b=AVobyFrRU7u6D42yPTxxFBVsPxxQ+C7XALycn3hLxfgilpoTHS1zK7pYu5HTCNcJQ9
         pjDlHqcM9jCr1lKRO3Wrqnb8w2CGbMwpzZuWAy8gnahuMg9ED+EfMDfRvjC2bsvNUMDO
         SVNrXLtPYFKyRDZxdUDoGF3CG+8JOTWOI0VKj5Lv16qhDQubKFlJMaxfLHZE08QZVIqR
         HozdhtXzd1crz78QOUT7Iz20BQegYtvDX4vCJ1HeFPe5A4cGaVuKNRidJAxvHyYZrJF4
         JYBnhplDCySE+ywW33iUjkqrcQcOAH6o9MIzRh4kDqX+1bWFWyvz2tDwu3E6zTOTZBjD
         mZqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273037; x=1797877837;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJCCg4SW3zIZctAXKKWsXZxumuStXip7YxrD7OY/ge8=;
        b=laDTfIHupX2lzHxjLMylz+WGNzQHEj4bYT9mZgeZNT/FrvI7ABzzBhbXXSw+/XR526
         RvTaKSoSAxkcjjGYSAjc/1fjeUgjOTgUyqqpUHIlCep9tEMTRKweUbGqFry+OHy0Vifu
         5NK1z+vMbbP2Oupd+IK6r/jArWsYO3rJImofLPIFHIjQn2FuWeS9jj6Qb7cT0gLBJ7/9
         TouwZTvWvy9HEQbR9HO9QIjWjGSm/CCi1pe+LDGPYSJJoY9Ha+4/355I621IT01ozK0A
         +5g/7DeZQX0Eq6rSYBWrPw6hSBM6B5wS/tNbTpoVvjFRLezfZI6qsZ9HISPfvugmNw2M
         SgKA==
X-Forwarded-Encrypted: i=1; AL+hErEQwpbLuEn2OsOgKZlXrR8LNi79mdK61sKDulCOB85lh7OOsU95e6qM7A9DINYZuK3k50i1jJ9KdbCFaoTAAok=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YHes2X1Vo4GzT625Cu7QulEGAHotoiMF8MIm0j3nNjpD2TsM/
	D5qK+0/20D68/osLfihGPQYYexSse0wHLULjiTuoV9IgyK0Xntp4YzXmon3RUQEkjppS86OJdl4
	j6645ZtgXsP92PQ==
X-Received: from ioid3.prod.google.com ([2002:a05:6602:1843:b0:9c7:5697:9ad7])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:60f:b0:71b:cfa4:c1c0 with SMTP id 006d021491bc7-71c623a62f2mr7243699eaf.46.1797273036993;
 Mon, 14 Dec 2026 10:30:36 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:36 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-18-dmatlack@google.com>
Subject: [PATCH v2 17/18] selftests/liveupdate: pci: Test ARI Forwarding with pci=noari
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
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
endpoint, i.e. that the root port above the preserved endpoint would
have changed too if the next kernel didn't adopt its setting. Test
definitions pass it with pci_vmtest_expect_control_changes().

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../selftests/liveupdate/pci/luo_pci_test.c   | 34 ++++++++++++++++++-
 .../selftests/liveupdate/pci/noari.vmtest.sh  | 13 +++++++
 .../liveupdate/pci/pci_vmtest_lib.sh          |  7 ++++
 3 files changed, 53 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/liveupdate/pci/noari.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
index acbc8b3ba816..56cf7ac228e8 100644
--- a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
+++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
@@ -10,6 +10,9 @@
  *   -p <path>        Endpoint to preserve.
  *   -c <path>        Optional. Endpoint to bind to the test driver but not
  *                    preserve.
+ *   -x <reg>[,...]   Optional. Registers that must change across the Live
+ *                    Update on bridges above the control endpoint: "ari" for
+ *                    ARI Forwarding Enable.
  *   -m <bdf>         Optional. Device whose config space is written to mark
  *                    the phases of the test in a QEMU trace of config writes.
  *
@@ -95,6 +98,7 @@ static int nr_before;
 static const char *opt_preserve = "";
 static const char *opt_control = "";
 static const char *opt_marker = "";
+static const char *opt_control_changes = "";
 
 /* strcspn(), which nolibc lacks. */
 static size_t span_until(const char *s, const char *reject)
@@ -112,7 +116,7 @@ static int parse_args(int argc, char *argv[])
 	int stage = 1;
 	int opt;
 
-	while ((opt = getopt(argc, argv, "s:p:c:m:")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:c:x:m:")) != -1) {
 		switch (opt) {
 		case 's':
 			stage = atoi(optarg);
@@ -123,6 +127,9 @@ static int parse_args(int argc, char *argv[])
 		case 'c':
 			opt_control = optarg;
 			break;
+		case 'x':
+			opt_control_changes = optarg;
+			break;
 		case 'm':
 			opt_marker = optarg;
 			break;
@@ -527,6 +534,24 @@ static uint16_t get_status(int fd, const char *bdf)
 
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
@@ -567,6 +592,13 @@ static void check_devices(const char *when, const struct pci_snapshot *taken)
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
index 000000000000..e2ad9c8ff440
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
+pci_vmtest_preserve_below_root_port
+
+pci_vmtest_expect_control_changes ari
+TEST_CMDLINE_STAGE1="pci=noari"
diff --git a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
index 923b5118438b..7c31f71fe045 100644
--- a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
+++ b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
@@ -82,6 +82,13 @@ function pci_vmtest_bind_control_endpoint() {
 	TEST_ARGS+=(-c "$1")
 }
 
+# pci_vmtest_expect_control_changes <reg>[,<reg>...]
+#   Check that <reg> changes across the Live Update on the bridges above the
+#   control endpoint. See -x in luo_pci_test.c for the registers.
+function pci_vmtest_expect_control_changes() {
+	TEST_ARGS+=(-x "$1")
+}
+
 # pci_vmtest_preserve_below_root_port
 #   Preserve an endpoint below a root port, next to a control endpoint below
 #   another root port.
-- 
2.56.1.987.g2ec0ab4260-goog

