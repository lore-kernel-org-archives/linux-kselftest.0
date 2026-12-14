Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273024;
	b=QIr9u5YrN9X7IIIHRViuGdvr27VfsPcO8nRlz3F4UUIFOnw268wiCkcKNVg8RDcZU4r2
	 OSXAKRiWcjuuto/cq6695FIZfooJwzuLGBIrb2z29Oq4u6foIxSGypOX4jTf8VozRgCtW
	 r5lj2wtk1NcmfIBhp9JdeuDLmNRPfbweOkQfTu/xWqlCwKUOeHZrZpDRSZ/Fmg+Qz90XR
	 Vc0OvMvfDUWzWYIZX1uoQ8N1sxdT2ozGtRcHhxDS48mjUbDsaT/GNNJ6ILvHZrRsZCUlE
	 6picaskVKxRmTmiiAZACEYf2alVm/vfAQjKzCwgeiwwpOkU+QIzd1Gk+zWyklaLNqCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uG+knrrdYp6vc51gJDb22Wp3YDg5IIPq1nz6hrYt8R8=;
	b=IIJOOwnwli7mAZlWllpavmr62PLCaUJ76CPXrcMn7hp01a7LdzM1zL8RWPffsctZXViD
	 JWwRb1nFtbEnOgvzBEDTvF6ChpZzJvG4Eh6hmiB2R88DrUoiBJeo8V1ymap6zCcUO1QEo
	 TrHfTwZ8O3Rmxi49d9MvHUGEENKo7iwvqO+xJj/rsxik+5Wqp/cUy7G1rzSIn+j+qOciV
	 Fc31A9HcXBPj8L3nXD0EYx0nlNDvG52ofAv6GRURoRmLdNMUcwC8Fh88pGHTkZy1jSWi/
	 3T375fEON2bEHDCuKcTAaSQvIVxIs8YcSPLHXBGE3HWagtVyYGJqzCD5VBtJmAgsFYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DVWGSs8Z;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD2D60A261C
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD2D60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DVWGSs8Z
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5803c7711fcso6123b6e.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273023; x=1797877823; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uG+knrrdYp6vc51gJDb22Wp3YDg5IIPq1nz6hrYt8R8=;
        b=DVWGSs8Znw7K4eb/kfbSIvEE66B0pVF71Ue3vQOiwQnsRdBUXRPAinwB2FOLYBgs9Q
         oRpOfogdhqkxbDGs+lNa0qoq4Vdz33DqN0+qet7isUO3NpRzMQblRMCPWNwAKPodlkqB
         K+9g+mAXeizRVT4yNkGDGrgoXMSC+e9sJ+ZrgxF8vhdrZQOUgW3BCNNH4VPr3IYKmxik
         a179YZcd+bGwFhHurWj7ki3Lf+7jL3ZKQoF/sTe5hsu/v8dac3ulCXYIQUZOFqAnNOkD
         ovVxewb0Nx2d7ifQg6e5MuG4aOmK+VzzbPg6QbBI1Z90IkxSVbQnyFdXk5LASTQmA9pj
         wL0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273023; x=1797877823;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uG+knrrdYp6vc51gJDb22Wp3YDg5IIPq1nz6hrYt8R8=;
        b=nWqCi1rPJtc+tIcbpxA1KTFCT8AyFBPBY9jH6PpLYVDD+7RiOWlVHjmc53tz41Pz1t
         G5qlSz1Oq1qBCjKAhZ94GgIBscxyQcsFUandgm9oSgcbQUGQbHsytJ2+QK7bOZJ/Rt4Q
         ewL9sd4WFIVj/OngD7QgFeRVsXaVroER0DtO0aazdxPDlJssyx/nbO0fmf22p0crIJQN
         O2j94FyGGgTHf3UoJD/6rxvd+iDhGCF9Aeub2jrb/W2hMi7vO+MhPAuoX7ALZBlxSj0G
         y/gS4jwKQSts1SkpOrwcFmgczWnav9x8UgqI68qlM1QV+N++JtK1AZNGUUdzEKImhZBi
         uSlw==
X-Forwarded-Encrypted: i=1; AL+hErFLzoqWcGQEK9pZ8L+m80YjHV5rN4TCwbSIt4pQqRsN83ZRq95xB6dd4IvbqiVtDZiiOS4oYfQ+fKQUxHMvD/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NVyJfNA3gmv7fbkRxLR/3xPRqCHSR5KZj8QZPIm2i0lxHCSNA
	30hNhrf6wogo8Ei4rN4hTYa5IAVCEISaD43WBMcRWr7R4CYUAkfTfF/g+ZuYdzwx7IWLwGWFlxv
	CPqbN+a9A4AAjfg==
X-Received: from ilbdw17-n2.prod.google.com ([2002:a05:6e02:4111:20b0:54e:a7dd:848b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c89:b0:71a:de26:e950 with SMTP id 006d021491bc7-71c623628a1mr7146273eaf.14.1797273022540;
 Mon, 14 Dec 2026 10:30:22 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:24 +0000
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
Message-ID: <20261214182938.3188494-6-dmatlack@google.com>
Subject: [PATCH v2 05/18] selftests/liveupdate: Build vmtest.sh's binaries
 with the Makefile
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

Build the test binary and the init process for vmtest.sh's initrds with
the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
separate compiler invocations in vmtest.sh. The build output goes into
the workspace, and is removed first, since a workspace given with -w may
be reused for another architecture.

This leaves a single description of how the tests are built, so that
any kexec test added to the Makefile can also be run with vmtest.sh,
including tests built from multiple source files. init is now built
with the Makefile's CFLAGS rather than stripped and optimized for size,
which doesn't matter for the initrd.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 36 +++++++++-----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 6cbee44cd27e..8d465f969f8b 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -139,29 +139,25 @@ function mkinitrd() {
 	local build_dir=$1
 	local kernel_path=$2
 	local test_name=$3
-
-	# Compile the test binary and the init process
-	"$CROSS_COMPILE"gcc -static -O2 -nostdinc -nostdlib \
-		-I "$headers_dir/include" \
-		-I "$kernel_dir/tools/include/nolibc" \
-		-I "$test_dir/lib/include" \
-		-o "$workspace_dir/test_binary" \
-		"$test_dir/$test_name.c" "$test_dir/lib/lu_utils.c"
-
-	"$CROSS_COMPILE"gcc -s -static -Os -nostdinc -nostdlib		\
-			-fno-asynchronous-unwind-tables -fno-ident	\
-			-fno-stack-protector				\
-			-I "$headers_dir/include"			\
-			-I "$kernel_dir/tools/include/nolibc"		\
-			-o "$workspace_dir/init" "$test_dir/init.c"
+	local make_cmd=$4
+	local output="$workspace_dir/build"
+	local init="$output/init"
+	local test_binary="$output/$test_name"
+
+	# Build the test binary and the init process, from scratch since the
+	# workspace may have been used for another architecture
+	rm -rf "$output"
+	mkdir -p "$output"
+	$make_cmd -C "$test_dir" NOLIBC=1 OUTPUT="$output" \
+		KHDR_INCLUDES="-I$headers_dir/include" "$init" "$test_binary"
 
 	cat > "$workspace_dir/cpio_list_inner" <<EOF
 dir /dev 0755 0 0
 dir /proc 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
-file /init $workspace_dir/init 0755 0 0
-file /test_binary $workspace_dir/test_binary 0755 0 0
+file /init $init 0755 0 0
+file /test_binary $test_binary 0755 0 0
 EOF
 
 	# Generate inner_initrd.cpio
@@ -172,9 +168,9 @@ dir /dev 0755 0 0
 dir /proc 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
-file /init $workspace_dir/init 0755 0 0
+file /init $init 0755 0 0
 file /kernel $kernel_path 0644 0 0
-file /test_binary $workspace_dir/test_binary 0755 0 0
+file /test_binary $test_binary 0755 0 0
 file /initrd.img $workspace_dir/inner_initrd.cpio 0644 0 0
 EOF
 
@@ -268,7 +264,7 @@ function main() {
 	build_kernel "$build_dir" "$make_cmd_build" "$KERNEL_IMAGE" "$target"
 
 	local final_kernel="$build_dir/arch/$arch/boot/$KERNEL_IMAGE"
-	mkinitrd "$build_dir" "$final_kernel" "$test_name"
+	mkinitrd "$build_dir" "$final_kernel" "$test_name" "$make_cmd"
 
 	run_qemu "$QEMU_CMD" "$KERNEL_CMDLINE" "$final_kernel"
 	ktap_test_pass "$test_name succeeded"
-- 
2.56.1.987.g2ec0ab4260-goog

