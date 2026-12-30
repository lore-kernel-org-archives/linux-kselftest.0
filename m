Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651451;
	b=HvZuFdSXmHkUG4fo7JdxkWQOkPXaSrgrkFDH6aoIelWI8zOV+K4Cc4w6vpdDlXYtd6D2
	 NnfjDYR0gP46YU6EUXCEStMMpPdOCPTnNA8KN6LOaBakJYEq3eJYVW2XQJ2TK3heoO1xP
	 WVOo2Sz62HIt3npaKmXeHjRIAiNvgbaKARJVGI0Xi3XfknrA8JerwIfEiS2shmCJYgOmr
	 nvqWrkbH+0BH29EJ1PpMKIlUZUdZozHi5JGNxCDb5OQpWB0hjhTLG5rsReXWY0+UaEsrb
	 pHO8FDSKSqzs9Sp72c98rKeB+Qy4c8l03CoCrUpsNbFBw4ka73xIdm5/KTLVYMqI3PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vN0ZrH5Nyt9fk/K9NQDka9ldfNoe5f1HOWEjUQ5lfB4=;
	b=SFbPW0Tq9WregYfIf9KCp9ywfmPk9uFO48dsO3ze2/NH/myZXTifmq8FS9fJt23zLUj/
	 7GgX1QlxFpZUjcXo1Q9338XGq1/4YplBzzJr7+I2lrGl1jb1NAnoDu+NbvSsgg7aI+wKU
	 TULb7jdUE15sL34TVXI12btCsL4mWZANkalu/BB4BJ0FV1IoRPj/ivZQVpBAxObwHflsG
	 Pn52mkeVKz28HfE8NXT7YSA/4iZtS2JhNureVggqIcI/krswc+uESq9jEXxlf5Wapzg+6
	 U8y3/Pusk7B6GT6ZS2oGKudfEBd9+7UcKFw9WeoCpoMkoujLdFUEqvrFwPeLYX8uhPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3siiydo;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA405606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 17:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA405606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3siiydo
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1540b4945so2580883f8f.1
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651449; x=1799256249; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vN0ZrH5Nyt9fk/K9NQDka9ldfNoe5f1HOWEjUQ5lfB4=;
        b=x3siiydoEimK8PzWczffuaH2j6b+0CqTN3MXqkqPUNom4N9SO++7/RCHvnnYJw3UcG
         dEh80tj/ghY0Wovq2MnMfAnJpA8WvR9DohmPoD2IozMqbQ2qOQaSwlNIAuTMZUuX7zxt
         O7iwTdXhnnpGTh9H3pey2z0XoyCkKtDQxVm7X63b4gc7J67LHUsicTJ6d+MQgkv3YEGh
         fn/9Xr7CoN4nOl3csbZwrFCOp+wDeh8YgKt5mBNX8ylND5TkfinkN5Mi5bATKAZLegNW
         bwCmlZK9MgdmZS6ZlEecE8YwuH1+2/ta+GnNjiG418ThQs+hfyiwdmB5nBFIlpkhdKwj
         CafQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651449; x=1799256249;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vN0ZrH5Nyt9fk/K9NQDka9ldfNoe5f1HOWEjUQ5lfB4=;
        b=bRWxk+/CsC3aQCr0cXY87vhIrXA0BOPWBBEhTISQ4ZdPC/pGrO4mi6qaWAQ5STZyRl
         FOJPSO6q2abJmcZxj51P327HZgpC2KyoBSxJ6zOavXWt1NV2R9FJQgCjudd040YYJacM
         adsQnos/BzpvuZlgmTgvb37a9Rw1Bb2/sKd6TuRH/Qclz8Bac0A4cY4+lTpleRuqGH0f
         9tdGYRXkx3XJUU7uQ2mRyx3m0EJ4DX1RI+IPz4vDyRsO7GXjsTKyBxkrpVV0Z5UpR8In
         0vNBqPHqGkVhOaLHRnqiCYWlDjJvTSQqNl1jsWf5Jo+pMMj0BxrOrN0APHfjCh/UUwqQ
         hNwQ==
X-Forwarded-Encrypted: i=1; AL+hErGZNZR2l40pOdYRZjcb2SXFJdmA4qNJrokN60rQtm63dBWCD4JZ7/A4/n94fspYsJEd1BUa65BQZiRa3p9fjvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+4qLDivfWYo7zN6c0WckB/qgxBkkeafsARrsoDELGBVTU0Tjo
	fU1gRINlxU6tWSwXoKpFESqQm60Q3BQgxxusrBr4oMX9YzmmE5PxCih+
X-Gm-Gg: AZFdTZcdcH343VsA0aFpQwPw2YpL2diqabLOZ6Iavu7JQFbqC23GEQJK1AuOXXXp2LS
	wRU4Xl56+F2LK5rs2uhcG7j1BhnPvbMo4NmUtGp6igHFlhOnwBY4sGDOySfx5eEjfUo8IWzE2kO
	2YSkgmK1MXQjhEmNs9U4XF3ICKbIu3iIyJZC4pKKZpom9V8b8sMFMDoxQeKNym81gdkA97gpJ5D
	dd/5ZxG5wZOIKlg/xJMcTGVKyW5+51FZaBSEHden9tDsq3Ei5H5dJ44Lhe+WoTVzT+3BgJ+SFfc
	lyntIyodTNIxo/VY9EwzwjgyA0mPvhhMkmtwACh5nmVIESVFJGZYORf71EMKQI5pFE2r+jKxQxv
	HwYcotTjn2oVo69BS9IbnReyUogcLR/wI2PCZrR8U5GKfl8PAunkQvdC/7C4lCk8fISOqoyrkg4
	tDTjoFu5Cqj3Y6NYIpgYTPU5zOLiMuBawetRQxVfNmBgZq7HNnx44MDGbFL0SYClWwK+IGccYZF
	ID48eVYZOe3pPsWi2FiIqcc7Uy/PLS7lx1YQgLsfWQUrehN+Mt4nJQQM7gS0H+eaOgoNK7wrlQu
	Zp22lTVz1MIsAWiodF2Hr5g+sIWzq+/JNw17iehWgWp6F//yv6wcYSUqQO8zDdbJPWXyutVk8AB
	K72O5qgPJODg0ltkrMNtizbXLhRCJ2gC+
X-Received: by 2002:a5d:5f83:0:b0:4eb:b329:ea72 with SMTP id ffacd0b85a97d-4f00ddf4d7fmr46448167f8f.21.1798651448838;
        Wed, 30 Dec 2026 09:24:08 -0800 (PST)
Received: from [127.0.1.1] (55.red-83-35-21.dynamicip.rima-tde.net. [83.35.21.55])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm47560000f8f.35.2026.12.30.09.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:24:08 -0800 (PST)
From: Antonio Arias <antonio.arias@gmail.com>
Date: Wed, 30 Dec 2026 18:22:41 +0100
Subject: [PATCH] riscv: selftests: Skip pointer masking test when
 unsupported
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-pointer-masking-test-skip-v1-1-aad4b1bcf993@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOA9NWsC/x2MwQqDMBAFf0X23IUkDSr9ldKD6FMXMYZskELw3
 w3eZg4zhRRJoPRpCiWconKEKvbV0LgOYQHLVJ2cca11b8PxkJCReB90k7BwhmauGLlH5ydnjR9
 7UO1jwiz/5/39XdcNG/fV2msAAAA=
X-Change-ID: 20261230-pointer-masking-test-skip-8e74d2104c8e
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, 
 Samuel Holland <samuel.holland@sifive.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-kselftest@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Antonio Arias <antonio.arias@gmail.com>
X-Mailer: b4 0.14.2

Pointer masking is an optional feature. When the kernel does not support
it, the test skips all the PMLEN checks, but then bails out with "Failed
to enable pointer masking" and is reported as a failure. This is also
seen on real hardware without Ssnpm, such as the SpacemiT K1 [1].

Query PR_GET_TAGGED_ADDR_CTRL before setting the test plan, and skip the
whole test if it fails with EINVAL. Failing to enable pointer masking
when it is supported is still reported as a failure.

Tested on QEMU: the test is skipped without Ssnpm, and all 61 checks
pass with it.

Link: https://lore.kernel.org/linux-riscv/20261201181104.1436476-1-frederic.mahe@cirad.fr/ [1]
Fixes: 7470b5afd150 ("riscv: selftests: Add a pointer masking test")

Signed-off-by: Antonio Arias <antonio.arias@gmail.com>
---
 tools/testing/selftests/riscv/abi/pointer_masking.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/riscv/abi/pointer_masking.c b/tools/testing/selftests/riscv/abi/pointer_masking.c
index 2d540af7b558f0d39aa5cf8399fb0b1ba9d98a85..06083c5f00699eb8b17739996aacce44bf2658b7 100644
--- a/tools/testing/selftests/riscv/abi/pointer_masking.c
+++ b/tools/testing/selftests/riscv/abi/pointer_masking.c
@@ -336,6 +336,10 @@ int main(int argc, char **argv)
 
 	ksft_print_header();
 
+	ret = prctl(PR_GET_TAGGED_ADDR_CTRL, 0, 0, 0, 0);
+	if (ret < 0 && errno == EINVAL)
+		ksft_exit_skip("Pointer masking not supported\n");
+
 	for (int i = 0; i < ARRAY_SIZE(tests); i++)
 		plan += tests[i].nr_tests;
 

---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261230-pointer-masking-test-skip-8e74d2104c8e

Best regards,
-- 
Antonio Arias <antonio.arias@gmail.com>

