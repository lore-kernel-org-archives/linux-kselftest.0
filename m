Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273027;
	b=RqvIuS9JFNwCvP2xxxJ4B7uBdaJP9P0IdT03dg704ZwtxTzMQkKSjeCMxPKGCz2Go3p1
	 g71A5LK7IifzRtbZ9WwhmFJN4LR8NZfpCAfno3JvGCVl4FhBgVV3YeWxpKS+6OpXiNcB5
	 v5uoCsLNnTS6Cx6T6xwcaMCQeVRe5aoPRZluypKtMbN23CtXiiduAPRelFCkybNyC8aP1
	 exRT8e8+hl4FlUnja89eI+hxhuOWyNPsWY9dZHkRA4ShHIwVsbhB50TlY5OpbLb0VZXcT
	 P5mgAa9qbQFxTWHzSCrRxTSQlxOEPSkfLHBoCCEiujt+yMIkDaidTz3y8yPPP9zA04Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
	b=HYbCKO8D5/K4ud5ImyZiZYiBRAy5cdIUJnX1FTi8bHHRdxSAAHjEtC26O/AKkoZYBK4O
	 A7Cgu9mALxXJy6kAeTGZbYLs85osffq6mOF8znJkeNES16+TynJkFHD8JtTzXc4ov3MN9
	 hNRkaPRt86nDUfKcPWvkCdEIVztivpHYPh8KM32t2a1evfX/t+Khs4fABvmUqiacW2LRk
	 ZAQFz3pdFJeAQnm37NSKt0OsslxeGzOJr8OzbPQK5oP4PSD3Ne3L6WR5bswsTDhno9SuD
	 euVlV4JrOxdLlD/oVFSUvg6IwC+TUP4xHD8FtQM/8NMrJ/QIFuxPK9fXKvoI9mJm78w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=btzysfhR;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A60B60A3808
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A60B60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=btzysfhR
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5803c7711fcso6186b6e.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273025; x=1797877825; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
        b=btzysfhRJ2mYXOW3NB97abgOA4WFZqyCNdUwoCZ20sWloEAwJ0okjLXJ+nXmw5G2a+
         VextCX3AMLUVfTYY+gi3IA71A6UUAfzEGx/3i6mKMruWwtupiQkLB2O/Aj3FjhHsPoPj
         D5eNHQKbTuNwiaRntq5z2kGYMptvQgCFdgqGYcOGqs7opjy4mWTNdhxG5ap10Vn0FYFw
         wSepQbWzaqWKXc/pgnrJilDKZb0P1KGujKXNCtdYZ693KXQyD6tW1OPbrtyZBf/LU/Yf
         +B0YfSsp/J/yQg/cXEypxu9+zt75Rg+UoUgwmkMMz3MO7omKdj0ETaUhEuGDpoLpvU6I
         J/DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273025; x=1797877825;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
        b=zsywcIOhEoIGp8KRaE1EDK7sTzZCE0wSBkV+KS/L7voGAiaj0t8BlsF0l/dGKOtZnd
         jFeNLMsGMiEWK8vawIl4ZcdlJ8lnn+kM65yUhWMZo7IU7ulLNkgu/pGbJklf6N+pWBLW
         En1XnQUsaf87B9S1mCEizg3JJabYYjPXjkh3fpJI6fsJeHY5GKu6+eucxfiA3wElvygR
         sQZAFswv+kVVgf6WzyxL4gWINT5a+5Z1G0y72dCN4CLrcWiMLNUvZml/T9I91NA6lQj5
         rY/x/PcZrWj67nGGCikVUVwuXB37pZB0Mzl8X2oXXm0Bzsahfzhm2HC/k4w6BlhcQDQx
         mN2w==
X-Forwarded-Encrypted: i=1; AL+hErGepH6hQ03AFF5V007STMQnqf3k4AIqfxY1T/Lvz2pxKeUKYhcDLFoLK7nOQhjmNnYpoABbPJwVMhN2ma2gNtQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cHlGVzm60Gz7Ei32051mMGlI5+WRTJHMsIOJlI+nnxofQpbcu
	A3S5ModJ5bonKdQwS02xrV/iDBXYipnA5VdghNpDdpJ23/Tp+5EsJUOFwThor0RynlK8cziFt2N
	VLcjG30ozige9ag==
X-Received: from iofz11-n1.prod.google.com ([2002:a05:6602:850b:10b0:9ca:bcca:dd8b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:150b:b0:71a:fb0f:810c with SMTP id 006d021491bc7-71c623d19d4mr7025128eaf.63.1797273024978;
 Mon, 14 Dec 2026 10:30:24 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:26 +0000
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
Message-ID: <20261214182938.3188494-8-dmatlack@google.com>
Subject: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules in vmtest.sh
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

Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
and places the listed modules at the root of both kernels' initrds,
where the test binary can load them.

The modules are built with MO= so that their build output goes into the
workspace rather than the source tree. The kernel's own modules are
built too, since external modules need Module.symvers.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 02c16b3ecf38..3d7be794be6e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -21,10 +21,13 @@ KEEP_WORKSPACE=0
 #   TEST_BINARY          Test binary to run, as named in the Makefile
 #                        (default: the test name)
 #   TEST_ARGS            Arguments for the test binary in both stages
+#   TEST_MODULES         Kernel modules to place at /<module>.ko in the
+#                        initrd, built from the Makefile's TEST_GEN_MODS_DIR
 #   TEST_QEMU_ARGS       Extra QEMU arguments
 #   TEST_TIMEOUT         Timeout for the QEMU run
 #   test_check()         Host-side check, run after the test passes in the VM
 TEST_ARGS=()
+TEST_MODULES=()
 TEST_QEMU_ARGS=()
 TEST_TIMEOUT="30s"
 
@@ -152,6 +155,11 @@ function build_kernel() {
 
 	$make_cmd "$kimage"
 	$make_cmd headers_install INSTALL_HDR_PATH="$headers_dir"
+
+	# External modules need Module.symvers
+	if [ ${#TEST_MODULES[@]} -gt 0 ]; then
+		$make_cmd modules
+	fi
 }
 
 function mkinitrd() {
@@ -161,6 +169,8 @@ function mkinitrd() {
 	local output="$workspace_dir/build"
 	local init="$output/init"
 	local test_binary="$output/$TEST_BINARY"
+	local extra_files="$workspace_dir/cpio_list_extra"
+	local module ko
 
 	# Build the test binary and the init process, from scratch since the
 	# workspace may have been used for another architecture
@@ -169,6 +179,18 @@ function mkinitrd() {
 	$make_cmd -C "$test_dir" NOLIBC=1 OUTPUT="$output" \
 		KHDR_INCLUDES="-I$headers_dir/include" "$init" "$test_binary"
 
+	# Build the test modules against the test kernel, and place the ones
+	# the test needs in both initrds
+	: > "$extra_files"
+	if [ ${#TEST_MODULES[@]} -gt 0 ]; then
+		$make_cmd -C "$test_dir" KDIR="$build_dir" MO="$output/modules" gen_mods_dir
+	fi
+	for module in "${TEST_MODULES[@]}"; do
+		ko="$output/modules/$module.ko"
+		[ -f "$ko" ] || fail "Module $module was not built"
+		echo "file /$module.ko $ko 0644 0 0" >> "$extra_files"
+	done
+
 	# init passes these to the test binary in both stages
 	echo "${TEST_ARGS[*]}" > "$workspace_dir/test_args"
 
@@ -181,6 +203,7 @@ file /init $init 0755 0 0
 file /test_binary $test_binary 0755 0 0
 file /test_args $workspace_dir/test_args 0644 0 0
 EOF
+	cat "$extra_files" >> "$workspace_dir/cpio_list_inner"
 
 	# Generate inner_initrd.cpio
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list_inner" > "$workspace_dir/inner_initrd.cpio"
@@ -196,6 +219,7 @@ file /test_binary $test_binary 0755 0 0
 file /test_args $workspace_dir/test_args 0644 0 0
 file /initrd.img $workspace_dir/inner_initrd.cpio 0644 0 0
 EOF
+	cat "$extra_files" >> "$workspace_dir/cpio_list"
 
 	# Generate the final initrd
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list" > "$initrd"
-- 
2.56.1.987.g2ec0ab4260-goog

