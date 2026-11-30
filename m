Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079714;
	b=jrFp5dBMxgEu+rjVVvxOQiBxphYeyrU6kbvkIiY4uTN7JqtfYcVBhcDeTw25nQkFPe7j
	 n6qiv+CcgCR+QFOew9aUhk/BVDfrr+ngyC8BGx0qcN7EzE5iiAgW7/nQNikXz5iiPMBZG
	 avCBh/umMm6HgeN2PsoXsWp5UFFR5J3iXptpPOhXRM0Abx9fAHJYV+jq+XUuHJBpxZnpH
	 4egHJLo6Tn1IrF/6OdOFHAn5PQZR1HMlyCvapVU8pig7RbMJOWyy0SkBk8opuKE0pkOCl
	 hIV/gggoE188L2yyuZXcqNjSk5CwYytegEjzVk2obTujNsZ4eB7NLBK83ilp2k11kgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H2aEnuEVvtpYQArUuId3hNaRGEskvA2kBnO3f6lMJLw=;
	b=PEGI6UPqbGiHGVuJqttJZ0Teo9vxyQgY5UfA/U8dOg/vYWL7eGR/SDnNtxPmGZwo+DX8
	 h7iTOFnZhJWwG7OXvik/DS6zo4Ts0lS1gB5av7hv9EIUulXaUwor0IkeJ0oAXEYXAOZpe
	 FgKI43UwCYO7vRV4fOEt2RTtDGEyLGgJ+d68E8bEsVIiuVFOtPrzf8ic5Cld1+qKEwAYc
	 kqYTNGWZhve9C71kdWMaTZAZniEHxe7FTHD2uhz8e3aumK28eYxHOZpBjXhoXbz7Z3zZS
	 dHjCQ2LjjfO1rmm9TleXVV0no1F7JYaXew7wGxu6hMjtQKWYaifUE9hdqRilmeTkhAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vV26kaOU;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD7B606A31A
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 23:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vV26kaOU
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so94453445e9.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 15:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079713; x=1796684513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2aEnuEVvtpYQArUuId3hNaRGEskvA2kBnO3f6lMJLw=;
        b=vV26kaOURhCn67TE1aHbxOyfjSYoyn1jpDwPEwRDL8c12oE4BTJBA8BEDcCIYbsqQl
         nDjqwQLNgyeAtCU9hSYQfhCnjmae3qGzstSnnuwaSuWHmlu8rCD5h/L6mcTKVKEEiGyA
         O9vvJKo8ZjeubBAblazXPI1xByONcRM1Ksr89zgGpmnexToTl6zshOom+3f75N0nOoKL
         304PyFYQFRCxFGVKep+v2I3CxQrjNIHv8lYQdr7x/+XSbaAOfH8LVgzJuM1ZirEJ2pwD
         suBoRapIPypzSlS8JRahCKcYLuyOBUizZwS0K2FzlaUCogkIlRYWMmPM/q4IPZosIU6b
         Qcug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079713; x=1796684513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2aEnuEVvtpYQArUuId3hNaRGEskvA2kBnO3f6lMJLw=;
        b=S/QpZeGvWIekqeJbDm+9RJdY+y4O7uqMENTfnfaJ/BD8gb4/dEox7SbtwswEHkDS2W
         Y2t/FO1Kk5188SSxevrI2TW9EQi9wHjI7A6x43GoSg2b7Jcs7ViIHMo7WWjQnkxPzPbW
         P+b2b4yBFvKjlldqGM1/lSxyxCqMCopu68nEdoPYQfNEjlkH04SWb5P612M4EOfTq+Rl
         o4LLFslu4k62qGEBdl3DoOoNzp5hsDxewH2ZDxHeTprxmjGGFQxjEESO55J6w1paX64S
         WFevhXVm01oxuSDUMGK3P0/5/t1XqM5L1s/6DqRRWWVwzayO6lsBqHqIa9JxQo3WKEOI
         vkVA==
X-Forwarded-Encrypted: i=1; AL+hErHBhTZHiIYXOsfyl/AWcyZqUx960c/yCjMikW0l9+Yc7Wyy8T6xSRgMqWj8Ltw8xv6znDlPlkxHQSfoBeibAzg=@vger.kernel.org
X-Gm-Message-State: APuU4Z89nK5FL8W5ElnoQKLyjUM3yIUgiwLWTecr8HXnush3LVusllNb
	qFcWuEH2kKYFON4CNamn8XskSFipnWEHZZDQUSUwRRH8/d55COhBAx4E6sZgP8winMA=
X-Gm-Gg: AZFdTZfxi5oY/0GiojHxLEgkm1Bumecpt78a9TePRcmE0R7To2VpeanSEd4F6J1Syjr
	2cpIKOcxXTuD7o6dV8w85o1n23cUFEeKywdBGWJPuDLzxJfpiJqM2ZOvnWtN1xaFI10/hBe+lQD
	xX0+ukQzfLmzBimRm1vQ4IwBabQ9OC8vw4xsMwE8JKNFa+Y88nuKbB/6kdYqeyzH03Zo7dtLgl7
	WEhie3hgQvmrH3VI74jexQULEZqM6oa4k5679HeIVyJKY4zgy28yhqyV9vJSxDKKbthdjHC5G6C
	+hmH50X8dFrfmRTtUudkZF8Z+CEA1rh6+doFD5Q3fCRPOzg36ebmatLl0BxbUHzE8XGRm8x3AUw
	IzeuECJ1tfO/D+BqqInkRIgb2V9+MfBfZ/OuXPXxWT0fe8e3Vkp2x1W2+8Ah8hb/HqDuhXEq4XJ
	ZxuOYQQsrLiju7VQh5ev5YqIhfDDZaYSGbaRtsYYOvaIjETc+xT0tY+ejKE91MCBsbM6bJQVHWb
	MhaBTLGWs5cMlaxS0dAHA/Cv+5dNcvtK/S1ByVdGHhy1zIGmW6tkzgeNOQBnFAt6VKrdztKSIDX
	3W7f5r2Sh+1EKAYDw3BgioI1JuwVeezFtXpPHdD3wQqZGHS5cLs6peoYMIIV0e3HB4wR4fg=
X-Received: by 2002:a05:600c:4ecd:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bb8881e81cmr720620985e9.29.1796079712563;
        Mon, 30 Nov 2026 15:01:52 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm222654615e9.2.2026.11.30.15.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:01:51 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>
Cc: Paul Walmsley <pjw@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH] selftests: riscv: Check that hwprobe clears the value of unknown keys
Date: Mon, 30 Nov 2026 22:51:51 +0000
Message-ID: <20261130225324.1375872-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The hwprobe ABI specifies that an unknown key returns a key of -1 and a
value of 0. The existing selftest checks the returned key and whether a
subsequent known key is processed. It would also pass if the kernel left
a nonzero value in the unknown entry.

Set the unknown entry's value to 1 before calling hwprobe and check that
the kernel returns (-1, 0). Report the result for the following key
separately so a failure identifies which behavior changed.

All seven checks passed on a riscv64 QEMU guest running Debian Linux
6.12.117. With a userspace wrapper that sets the returned value to 1,
the original test passed and the new assertion failed.

Codex identified the coverage gap, drafted the test and commit message,
and ran the QEMU checks.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 tools/testing/selftests/riscv/hwprobe/hwprobe.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/riscv/hwprobe/hwprobe.c b/tools/testing/selftests/riscv/hwprobe/hwprobe.c
index eca4441ee..fc5a3fe0b 100644
--- a/tools/testing/selftests/riscv/hwprobe/hwprobe.c
+++ b/tools/testing/selftests/riscv/hwprobe/hwprobe.c
@@ -9,7 +9,7 @@ int main(int argc, char **argv)
 	long out;
 
 	ksft_print_header();
-	ksft_set_plan(6);
+	ksft_set_plan(7);
 
 	/* Fake the CPU_SET ops. */
 	cpus = -1;
@@ -55,12 +55,14 @@ int main(int argc, char **argv)
 			 "Existing key is maintained\n");
 
 	pairs[0].key = 0x5555;
+	pairs[0].value = 1;
 	pairs[1].key = 1;
 	pairs[1].value = 0xAAAA;
 	out = riscv_hwprobe(pairs, 2, 0, 0, 0);
-	ksft_test_result(out == 0 && pairs[0].key == -1 &&
-			 pairs[1].key == 1 && pairs[1].value != 0xAAAA,
-			 "Unknown key overwritten with -1 and doesn't block other elements\n");
+	ksft_test_result(out == 0 && pairs[0].key == -1 && pairs[0].value == 0,
+			 "Unknown key returns (-1, 0)\n");
+	ksft_test_result(out == 0 && pairs[1].key == 1 && pairs[1].value != 0xAAAA,
+			 "Unknown key does not block the next key\n");
 
 	pairs[0].key = RISCV_HWPROBE_KEY_IMA_EXT_0;
 	out = riscv_hwprobe(pairs, 1, 0, 0, 0);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

