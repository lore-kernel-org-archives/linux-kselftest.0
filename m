Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374953;
	b=qTJ5DbP3EOshgbpaFSYlULlIoNJM3Dxm2SRUYW2ZGmlMgNhc12XZ+3Lh2Hr6goIrJA1d
	 +K98H7rUnXhPJISiVGmajFU1R+wplAqxaKApGjMohqAACgIzvHpKkhAZ99/pO3BfV5x1I
	 uMPqS9FJe6CL1VUtzLywaZ4JfY0HqOqLqkhPIM/skWeS+PzSKWkZ5JFpW5WuHm0VBRhOd
	 X/IMsKbxnQqJpydMKDy5arqtqZuWRvRwx1r9Bp+3Vj/oxc0gP3o55Ydz0007uiXJpmjR2
	 eoBXOP3H+h/IbZH1dHAu4b4FfbMWfhc7h/OdueDc4c8Rm0KW8vxGW91zW7nzLtVpbcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vu6gz41pRouiwvtRErlUk3fP9B9/TpaXhnvcimi5Yz8=;
	b=uPz/W9HTxKR22Yduy31At//VG+h8Lyp5EWkQfwjdMu/9rfQIOOG442/PCKGzV8CoOrGw
	 yjDKGASMliIWGdlMHJzE5ESw6Gh/T56t3/445MwFL3qAf0+9gQaDQT57UgkheZdi88Wd6
	 wMnVcBWcp/4ehbv6ZGctcihIMjcW70kQIlK4AT71EwoFKdsAnEcxTafzrioXfCikPxGG7
	 IKxf4PB2hJ9z68r2B1iqO7pG8zai9XAz/lwKUiOJOPViP+U3okpCFhlJfUqwBiOJLBIsM
	 meUP5LeRb6/dLkcGQtoeVbCGPohSOczsr8tkzMNLthWT5V8GuDtk6MlD0jNOPoHE6jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=ihCVRBSP;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4D2606A33A
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 09:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D4D2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=ihCVRBSP
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1298285c88.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 01:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796374952; x=1796979752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu6gz41pRouiwvtRErlUk3fP9B9/TpaXhnvcimi5Yz8=;
        b=ihCVRBSPNQyZ+f9c9rL/Q4D5IkPD9ssznNRq+8obrrtUc2R/ZoCT5tkdB30R9+MQqV
         XUn//M01AWBWb2FWhvM1WiuNxtZPWx8ZyhqE5sqaWhLpRw1h9Uw30vL86wii0qLzwsdC
         EOks/ihBD/Vldb3BK8uNFf2l2+8/OE7DRhh7dm5SH7Vysp7Kgyc+q13b3LABjvibOt7b
         /aT8BGd4m9jXVh93v5H/UjKyuPHcTM8elouZoTVSaS3vthiTPWoWbJxdEWKsY9MvSD4B
         y7mJExbSSOPmVOJZ28ZqZl71do7/+w6T8Cn9hEAR23+NQ+NHfcPiICsRZc/pC73w5NP1
         B09w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374952; x=1796979752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu6gz41pRouiwvtRErlUk3fP9B9/TpaXhnvcimi5Yz8=;
        b=uaBeJ/LCzDmPjMK9XiK2K4wUfbhwdv4FhZUmKOo0W+HtDXlweqwySpg7VYf3hyFicy
         J5hAt8z+xTOw9tSovP2jomXM0vaNJ6JU0Uv3hXfK7ppLjxiT34FEdN2D4VUaqYzENcqg
         7RP4VNhC4ZFi3JtSHqVRjdz0vi3Ep+NXkH5IAAYamg0fbVoB2slfkoRSXEWIByFQWfZ8
         eFv+Na5eRZSVIKkiuZoF84aBgAFsNIsPbvmQmU2crSqIXexv0c0keZYxyBZY7zdGyfEN
         g4MIxr187xLh/ZjE+GhfA1KhP+6utrm3MarfzEPgup+q+ccxSaSdjvdkv5S3Uv8tMrUj
         wg0Q==
X-Forwarded-Encrypted: i=1; AL+hErEOmnK7FggzUJnjkM/ihYNiiFsOLR/0cQ8SCztcDm41AWy1v2K6UY47yGPYQDpHibbiK6e7MRavt/yaBCQFwRg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ftvme+gsjwFLgzjHqkPcQEXChhkfYpgLgV4euBy6xQ58orft9
	J7JKtZQ/+wWS1KMHUHZodDwYPmSx+oGD6U4UNtnwmgFO06+vC7TmkM/owKNQQ7c4qvQ=
X-Gm-Gg: AZFdTZe4PAOSgniDZUczbpLHi1rkW3ImwF6uGJtfAXuWo/xsqTH2IpSs9sYpetGldo1
	Aui7eddfaAUFu36MpTBVnyhQ2PB4HhcevvjaFjQiYZXXtpdzOcot9AThub+oN4Eh//fELWHZpxL
	Ro9K1LQiehVmnK6/FoNXoxDlPn46mQof+ThEKkcgH4Lv2h6mWO1BxhbWKXlCBnAvOSAohGI3tfw
	cKb/pkmcFg8XmNPyzIV2fsiNUbAYsyBr68jJrhAddnkgbPxZAZ6BmhWhbt92NXNZMwGkS89k4jZ
	GKDpLCDYyJLuhp//tBtmtxGIILoGmK2MxSqhjLcrVdNcpokKTvzpIM5/MLZfy2d2W5Pb31++Du7
	ez0qgGsLFJNih47pBZPC2sWh3VtT0ZDbF0otKk44eVEAoQ7ZoweEbJ0A971yweZ5+3HhGZE68/j
	iDurTzYMzFk7pzG1qs02Jqu9OcyDLKcR7WSqGP/LYQzu0Ak9sAICGc6aNQ2Fzs/4k6jNOU+HySi
	leAfcOkhGZKtB/nnigA3yFTd6l+2wikXIcGgykvgsH+lsh9vj+mm7Rg7/15rVg3yACVsLvmjyfl
	33tsI0QjmO+9anZVK2Gtct5bgai8/fG+4qa2yq0o8Q==
X-Received: by 2002:a05:7022:1504:b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5d70e90ddmr1955533c88.23.1796374951449;
        Fri, 04 Dec 2026 01:02:31 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm6104734c88.8.2026.12.04.01.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: shuah@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org
Cc: Zong Li <zong.li@sifive.com>
Subject: [PATCH] selftests/riscv: cfi: fix $(OUTPUT)/cfitests build rule ordering
Date: Fri,  4 Dec 2026 01:02:28 -0800
Message-ID: <20261204090228.3304832-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The cfitests build rule referenced $(OUTPUT) before lib.mk (which
defines it) was included, so $(OUTPUT) expanded to empty and the
target literally became "/cfitests". Linking then failed with
"ld: cannot open output file /cfitests: Permission denied" since a
non-root user can't write to the filesystem root.

Move the build rule to after "include ../../lib.mk", matching the
convention used by other kselftest Makefiles, and capture the
toolchain CFI-support check into CFI_SUPPORTED so it only needs to
run once across both sides of the include.

Signed-off-by: Zong Li <zong.li@sifive.com>
---
 tools/testing/selftests/riscv/cfi/Makefile | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/riscv/cfi/Makefile b/tools/testing/selftests/riscv/cfi/Makefile
index 418b4b5325a5..9d84ed24a73b 100644
--- a/tools/testing/selftests/riscv/cfi/Makefile
+++ b/tools/testing/selftests/riscv/cfi/Makefile
@@ -12,14 +12,19 @@ CC := $(CROSS_COMPILE)gcc
 endif
 
 
-ifeq ($(shell $(CC) $(CFLAGS) -nostdlib -xc /dev/null -o /dev/null > /dev/null 2>&1; echo $$?),0)
-TEST_GEN_PROGS := cfitests
+CFI_SUPPORTED := $(shell $(CC) $(CFLAGS) -nostdlib -xc /dev/null -o /dev/null > /dev/null 2>&1; echo $$?)
 
-$(OUTPUT)/cfitests: cfitests.c shadowstack.c
-	$(CC) -o $@ $(CFLAGS) $(LDFLAGS) $^
+ifeq ($(CFI_SUPPORTED),0)
+TEST_GEN_PROGS := cfitests
 else
-
 $(shell echo "Toolchain doesn't support CFI, skipping CFI kselftest." >&2)
 endif
 
+# $(OUTPUT) is only defined once lib.mk is included, so the build rule
+# below must come after the include, not before.
 include ../../lib.mk
+
+ifeq ($(CFI_SUPPORTED),0)
+$(OUTPUT)/cfitests: cfitests.c shadowstack.c
+	$(CC) -o $@ $(CFLAGS) $(LDFLAGS) $^
+endif
-- 
2.43.7

