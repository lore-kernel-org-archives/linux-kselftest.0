Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639074;
	b=VrDzUJxEfBd/+zrzt0JWbvo/5TtB47tT2xftCIJmmmU4u9ZHC/Uzhp07GW2UKJrxE1mO
	 FL04dljMpqtFw9AOkzmz9kMBN8Es7Qyb5SKHY4++/GOFk8d+khmK1kYwkac8+5q+hAj+0
	 fi4jekT0z6YQ7VIkceRpP/sNCg9VSu5Z5qfBeyAjfagpBpbHom876bQ1669r7DEGm8YI6
	 I+ZLfIOE6slwBx32J4cAX7sfDmr4qN35SeVPNchKihfdl4iCzqznMMYxvnnUWE5r5NfUs
	 KoY1P5+BpHmnMShUeGq57e1/j+RbjGJRkOBY1CagKYExtVw4W2VWU9XhCyvp5xaCncQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lv4i60i05+dt5oZGCyirSKuhMZz+QRvh5n7DPNrlXrE=;
	b=AEJiaT7IDmpSWaDTvSrYzdXPi3Hj2wex5Zp0BPMGPujhNKS491YFzQPhGR1Und9nKBmL
	 0QKlP/QBlcksG5jz8qCkEEA+peerkE1MFCG0Yq6tghWLYTBX3vJgPo+1cGPuaT9fz18bn
	 jrBO2vHYXoQzBl11IjbCLiBTSPzhI39F3SPqg7+Ze/e9HuNv9J4wKYojdGpx7M69ZqAvy
	 cv7zRWweeIQZaxI6kodAvoYPtQsRUT+KuTtMyuxKS0RxkYDX9lNDNq7ZzPmIptkba9aKk
	 8VixH7Ptt3zDBCUbwOJVtVKGq04aS3PsDY2oIuyTeJUcfgee0zzMeMysA2NFonPhO+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrK+boq9;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B24606A685
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 13:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B24606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrK+boq9
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-7576cea030fso1244816eaf.1
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 05:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639073; x=1799243873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lv4i60i05+dt5oZGCyirSKuhMZz+QRvh5n7DPNrlXrE=;
        b=yrK+boq9aZCSSxWrBDqXT52wlrRVxhAcHooghBjK/iTcVf58lTmG4dZsPxQjI1saxM
         iovXdk4QUo0xs7IBJ9l6yGgQrz2OWHdztMMDU/5ri6zUi2lNRp3ZCIw3UD3oW785OTve
         bf4kvDA2uCLZ1+eti/t+4h9SLg51nfN1QrSG2NG79r4i7Cr52RunCjQ3r+4wi9paP9gp
         AvygbpHm1EnOCw3PRp4xW8M3BkhLs1/lK4K9wJ2rb1N3Ney9N/fPvF6j21he9WR6ly+/
         uSBXkFF8twgba5o5FN79mBLNZn2aKRdlbnevBLKcBQQw/2g4nLZohYPa5I8v0ZSUHDtT
         nHQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639073; x=1799243873;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lv4i60i05+dt5oZGCyirSKuhMZz+QRvh5n7DPNrlXrE=;
        b=XvVKcGSjjtxe0cavHYqJEOohiqevzdLJoGAff28W+0W3VfJA2VS8O7kdWuEK4oPUwZ
         CBpsKWc2bMhJF0ZO13hGfVpfJNmtyU2HSiGG9B8gveBY5H60rFQKkL4hT/T5BANOLh/F
         IOBOhFs7oeH0wV/BhSU+2z1MXWgaNeDTZkj4NVxt6IlSAaZKtLWKOXn4tiqea+rWOq7a
         f+Sbxcewm3n8cFFu6xdK2tZk+1RnpC3juGb9OgN/WWhfZKA63wi5UxtdrXNTzAy1f2W1
         o58JYML8KLj38/M8FY0NUHSKFSrfGfuJz8qCE4d6LLsN0aD7iDVkV9szTe1HawE5iEdE
         CzGQ==
X-Forwarded-Encrypted: i=1; AL+hErE6W7kxXg9IwewYbduP64AhziZcRbdVgBpWQGgdHPR7ysvzj30NAalz7ujdHjAkZg+TWB8HrQk7fSZLPdN6bMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF1WP8mapIQVmYeQJHpF19+UfvOcfvPAHChX15aEnd0SGIplVr
	yx0WL/usOWWiT5xjvdaOcKhk8p+4YhH7iyRfUXCocjJzMwZRH8GI1r1MTLydQw==
X-Gm-Gg: AZFdTZdgRYT5IztZwSmjz2FYaJIolNx9Fsmg6ZLWmUH1TZWFfy0lU99qJWszxl2cWAN
	zAo9J+wsLzRMdqWoXdXGZUIS68rJH1Qo7YrXsVR9Mg/Rpg9MJQLpqhDP3btQgaYmWpvnxgVeFw3
	VWqqio7O35C+YR5qcm/h6vcqQjKCszOV+p/Xz6ir+F0fAJ+D4rN3nUx8Clx8Tyrw1oJi0nW+CAv
	nivLtGRq+lzwe/DqqxN4nRvsvtvSaDMtV45+0By7BQuXbCRXJfvak9AkQPywmSUTechIElf6PHu
	c72sIpCcSaHbixbvB93JNO2ZOcZxw5+jy+ARsgT0GYA55ofJoZPIi5A50vzoBPS1f9IRVMD+D8F
	cswOjjgqxXZDo2CDGfr4BIe11PuuvogrbnBGPucvdJ5LVB7RRolS3Wy/9lGvhNJtmmbbU5FhA2Y
	zSuyuJxtA21I2nfbK72qInkRwcHbaQLVfA5h8XJAxiDc/t+IakRPgaKB5REgO7An0ycT954WhLl
	XBSFhVUC+Ojj/5Rsi/D2Ohf/efHf8IuOkTKgMRL9PmmorEXfwEi0CEetsmb9SniuRe3QTBAl1ZM
	2m16RiOc+bPwGQv+LO4L4LvtSA+yQB065eWLHI/5LtArQJFCBvnYQ8U4VunzNUxQOmiUasxcHJL
	OBorgNaeRvE0DPj2TUg==
X-Received: by 2002:a05:6820:1985:b0:727:90ac:bf16 with SMTP id 006d021491bc7-73ac505a870mr18487168eaf.37.1798639073030;
        Wed, 30 Dec 2026 05:57:53 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:57:51 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 1/5] selftests/nolibc: add more tests for octal numbers in strtol()
Date: Wed, 30 Dec 2026 07:57:43 -0600
Message-ID: <20261230135747.406694-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230135747.406694-1-danishkhateeb03@gmail.com>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strtol() has a special case for the leading "0" when it detects the base,
and only one test covers it. Also test an explicit base 8, a single "0",
and a digit that isn't octal.

Suggested-by: Thomas Weißschuh <linux@weissschuh.net>
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 tools/testing/selftests/nolibc/nolibc-test.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index a924d53260fd..f8f1c30bf5ff 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2110,6 +2110,9 @@ int run_stdlib(int min, int max)
 		CASE_TEST(strtol_base36);           EXPECT_STRTOX(1, strtol, "12yZ", 36, 50507, -1, 0); break;
 		CASE_TEST(strtol_cutoff);           EXPECT_STRTOX(1, strtol, "1234567890", 8, 342391, 7, 0); break;
 		CASE_TEST(strtol_octal_auto);       EXPECT_STRTOX(1, strtol, "011", 0, 9, -1, 0); break;
+		CASE_TEST(strtol_octal);            EXPECT_STRTOX(1, strtol, "011", 8, 9, -1, 0); break;
+		CASE_TEST(strtol_octal_zero);       EXPECT_STRTOX(1, strtol, "0", 0, 0, -1, 0); break;
+		CASE_TEST(strtol_octal_cutoff);     EXPECT_STRTOX(1, strtol, "018", 0, 1, 2, 0); break;
 		CASE_TEST(strtol_hex_00);           EXPECT_STRTOX(1, strtol, "0x00", 16, 0, -1, 0); break;
 		CASE_TEST(strtol_hex_FF);           EXPECT_STRTOX(1, strtol, "FF", 16, 255, -1, 0); break;
 		CASE_TEST(strtol_hex_ff);           EXPECT_STRTOX(1, strtol, "ff", 16, 255, -1, 0); break;
-- 
2.56.1

