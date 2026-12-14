Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273035;
	b=kI+HmzJKkkCcAbbSVzmB1PDMxiUJ8ikApI5CiwvhbMQExXtQb1mPZQ4TY1yya3E1R8TY
	 rryUM3HlBwYcAbdKmPpA8C2GzjrZlfMcgOnd5/Uyaa2e4ouGHy+I6Hd2JuxiH++krCObz
	 LDv4NQDblhwP1kp2bWQLb5OxaSgXqHlw0/X8hxbOAQaP0m305iVdoJ2wWOs8MecU03qb8
	 a/xeWQuPleitWYHcym+Sx/N8QQyKoym5xW5juiEGKdhxUQ2xpy5ABuiKjnYdlO5+pF63U
	 FkrQ7wrkOwXybeic9+aCttS7LY5sbMG7N1pgzrUdhHnaBBx02OY9D/gcWM6za7+MmZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Uyqz5/4XSx70qcx7mhigLehufRz5Gw8DO8+QF0aM1zg=;
	b=PMwTwoLcA35wpb1eIhNMv+mJPPGhW7ZjXV1/AkElmEjgjKWJhoXMxPVxB52AH84GXZTP
	 IlidapdXCJ63snzchY9O58TCKIS4erHC4r77n3cjJXRwka8i9wLlB9gdmal+HJIslc6Je
	 fngLYTpvdouqGR+Kx02gpoJPrOfylS2LgQ4abhJQ1gddOnfrc/6YMTHznHE8+RqeiIIV9
	 3eFpkAq1KtEkTkK4rIXmHOvz5qhZFe5k2QOhYImBPUn28C6ijfWNn+tCCBcVSYNvOZbdT
	 QuaBd2TElj19dSAr1GMyoIpgQPm841i+64t8INFKvyboOIm+FE1pa1wjR0IUUJLbE2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nGIZL7VJ;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9F060A6F51
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9F060A6F51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nGIZL7VJ
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cbf700ddccso2709534b6e.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273034; x=1797877834; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uyqz5/4XSx70qcx7mhigLehufRz5Gw8DO8+QF0aM1zg=;
        b=nGIZL7VJzIJdwxKMOslduEli2Rovcm3by6Mr5MHFrq2/jhu1yLGNc00MelZy9g+Uwu
         SPnqXKhvxbup2X6oVGwygHIPRnH3gdWd3pnECE3c02RPlwKO63vqpAUQU9IY0Fx6Rzr1
         DMROSD6cU8ywkZktJMR0LBIYfuSxuT1L3KjYdEF578ggpueaIMhrB7QTdBm68AYdMga5
         OANETiolgkUDpaHxee3cjj7p7GEgbtek6KqhTbYsGbZVHZbt7MI5K51um9CPgKvMZmvW
         QzhrI39+tm9MEZz1B6Xp3aItlIT1vItXNTynTsQECWuGLDxhS4/FSWcTtTvFXDP+SX04
         ibxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273034; x=1797877834;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uyqz5/4XSx70qcx7mhigLehufRz5Gw8DO8+QF0aM1zg=;
        b=MYD+JatyuOzuWOM+c00nQACfJNsvjFJgpR6SVD9EvL/19LIfuoycNdta6YyfJ8O2/n
         Bs+mW5Mde9Aq5Bujv4W2wLp6nmF+MCeoy5G9OlC/cQFnxrD3lKDfZd28+/7bBNTv0uwf
         VYQFIJj2Zd4mQZuHhzGM5Z8TPVrgXrnqXHQ66DQrxVxmREqy1KoeppZatH7er7Nt2Hcp
         oYm75JbAQi2SYkFduQL3sSqp/AeidWzj/OPrApW/zY5o+Sd9zwPVmSdBn87ERnsN+q0K
         /7Q3aLeJjsnofUEYS7HyUOXMV70ZyvqJyMbHDeQvLIc5aH73wPyuTgndbGvBe75JgWKx
         LK6w==
X-Forwarded-Encrypted: i=1; AL+hErE3UBBLm7p6U7apbY0FKzgUkh7hoNNlMvFU/SLpY+2iGIcNqNGyJLksJRaEiWlr+SEqvWskmfdflTwtpgsgpD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RuTkujYn5N1pdkEg88Z9wUaK0LhSaCWuXe1WUpZ2/CVlukhT5
	24UlvvaZ35Vqg6lLZuRtFg52fXeE7T/D4zReHu5J5trWRk18SsZYa+eYmrre6mmw7j+zAHOSmOb
	r6FxoqvSJp/gV2Q==
X-Received: from ilop12.prod.google.com ([2002:a05:6e02:144c:b0:524:772:9afe])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:198d:b0:71b:1c49:5f22 with SMTP id 006d021491bc7-71c623975a2mr6686383eaf.42.1797273033457;
 Mon, 14 Dec 2026 10:30:33 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:33 +0000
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
Message-ID: <20261214182938.3188494-15-dmatlack@google.com>
Subject: [PATCH v2 14/18] selftests/liveupdate: pci: Add a test with an
 endpoint below a switch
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

Add a PCI Live Update test that preserves an endpoint below a PCIe
switch, next to a control endpoint below another downstream port of the
same switch. The root port and the switch's upstream port are shared
between the preserved and the control endpoint, and so must be
preserved.

Add pci_vmtest_add_switch() to build switches, and
pci_vmtest_preserve_below_switch() to set up this test's topology, which
later tests reuse.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/pci_vmtest_lib.sh          | 29 +++++++++++++++++++
 .../selftests/liveupdate/pci/switch.vmtest.sh |  8 +++++
 2 files changed, 37 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/switch.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
index ea373852d683..923b5118438b 100644
--- a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
+++ b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
@@ -47,6 +47,22 @@ function pci_vmtest_add_root_port() {
 	TEST_QEMU_ARGS+=(-device "pcie-root-port,id=$1,bus=pcie.0,addr=$2,chassis=$PCI_CHASSIS")
 }
 
+# pci_vmtest_add_switch <id> <bus> <downstream_id>...
+#   Add a switch below <bus>, with one downstream port per <downstream_id>. The
+#   downstream ports are devices 0, 1, ... on the switch's internal bus.
+function pci_vmtest_add_switch() {
+	local id=$1 bus=$2 i=0 dsp
+	shift 2
+
+	TEST_QEMU_ARGS+=(-device "x3130-upstream,id=$id,bus=$bus,addr=0")
+	for dsp in "$@"; do
+		PCI_CHASSIS=$((PCI_CHASSIS + 1))
+		TEST_QEMU_ARGS+=(-device
+			"xio3130-downstream,id=$dsp,bus=$id,addr=$i,chassis=$PCI_CHASSIS,slot=0")
+		i=$((i + 1))
+	done
+}
+
 # pci_vmtest_add_igb <id> <bus> [<addr>]
 #   Add an IGB endpoint at device <addr> (default 0) on <bus>.
 function pci_vmtest_add_igb() {
@@ -79,6 +95,19 @@ function pci_vmtest_preserve_below_root_port() {
 	pci_vmtest_bind_control_endpoint 0000:00:03.0/00.0
 }
 
+# pci_vmtest_preserve_below_switch
+#   Preserve an endpoint below a switch, next to a control endpoint below
+#   another downstream port of the same switch.
+function pci_vmtest_preserve_below_switch() {
+	pci_vmtest_add_root_port rp1 0x2
+	pci_vmtest_add_switch sw1 rp1 dsp1 dsp2
+	pci_vmtest_add_igb igb1 dsp1
+	pci_vmtest_add_igb igb2 dsp2
+
+	pci_vmtest_preserve_endpoint 0000:00:02.0/00.0/00.0/00.0
+	pci_vmtest_bind_control_endpoint 0000:00:02.0/00.0/01.0/00.0
+}
+
 function test_check() {
 	python3 "$test_dir/pci/check_cfg_trace.py" \
 		--serial "$workspace_dir/qemu.serial" --trace "$PCI_TRACE"
diff --git a/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh b/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh
new file mode 100644
index 000000000000..9f070b0b2b31
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Preserve an endpoint below a switch, next to a control endpoint below another
+# downstream port of the same switch.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_switch
-- 
2.56.1.987.g2ec0ab4260-goog

