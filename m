Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527513;
	b=vlQji5RH1IG3G6FB8Qb1YxLj9tQl4cyabkSG/T0g9j3UB6mUGNDVLU9lzdDiCicgwUXP
	 OkMie8+wxNh4FN1M2gTF/so3LYI4hNwQ3E8m+Y6TZj609GerB2ebF6T4GLgNclfa0dK8y
	 YWhkry6abEirzslc+tZG/t0RC+IRoS9bNgbGYZzTDjtZaXDgvQziaSLDAvif5YIpLwEUf
	 nU1xhne6wc+E5zJJA/XmARwLDuXTdLx7s02UqnWvq8oJJtBNahWwU1DlHgamq7u+st1Az
	 GWyGU3oUGBDf01E5HmTAruy9KqZi8Py5woWCW7N7tTVt33lXjI0Ykl98idaVCuVF6lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=j95LkKtDhiRoOqSwEUfEYbnA2D8YtcaKjvCdMdfkMEs=;
	b=ORRL3ov7h5M84ZbjTbipYLgkfMlC3VPjrPuYALXLsVjCN6qPcnSvTHok9vVWkaNt06c2
	 CTZfg8WYbtvYiGXMwBwUOjofwRN1mMTnNac1syVJnP6yPigvxnXs1GKUoPg8wtOoN+eGN
	 gXaUO5Ic6JFmYk/S1JRzhJdgpC3SuiuEFhmk2raQ/wInQzKLmac+/UaeWLtobk+3ZNvZR
	 9dcqq/wBOWZwof3xlX3xfh9xw32LOWhBeIuq0RCZ5Ws2n38Ohlj7k8ZpQvU7bBZncrdz3
	 nBdBq5ZwihD45K2tOCmg+boBEIIzvyfY0TrmNSi+3Jfg2AJcXppNeA4vDS1s5BX116w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9LWn5QK;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817DD607365A
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 817DD607365A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9LWn5QK
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so8313265e9.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527512; x=1798132312; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j95LkKtDhiRoOqSwEUfEYbnA2D8YtcaKjvCdMdfkMEs=;
        b=I9LWn5QK9GptWTS/J27+h1gU80roVUSdfwcfRIjAkIIAmepxu7xy1wXnXvmnVJoXIK
         Mzj05Yoivdmja8CvYrenZnKgGQ+Px4tZ8l9eQubKqCKyzQXjTR2HzfUcz0QJtbRJsmLN
         vp7YOithkHPiWuZXP1t0MTx8QJDQO4xVrGLe8XZ8Mk0r2VeekuuFxugmC0p8NWamyRws
         sgEfEK5zsF5p1EJ4ERemgPXWDf4KNdDY6rv4Q+mSUNYQ+bsZuTQwAxM/s6tRE/LZMCPl
         fVJ8lOKHrFI6Evo8J+Ss9lMqj8cJe8JrOz+idhWoK2IjsLMI4cuYXt4ZsJy7K6OxOEpZ
         PTiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527512; x=1798132312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j95LkKtDhiRoOqSwEUfEYbnA2D8YtcaKjvCdMdfkMEs=;
        b=UETyTg7qvVnaPwWkSVdfCALzeVVQKtYQTwXqA/673RMNVZz0TAUA8ywYIfDLHtzh7V
         q3Y+4IXJBMxHGa2HwdFgLJ0rcGTCui6YPIc8RB42PZLHMbpMxzU1m+kZpEauoxeAsPD2
         tR6ZI7qJt4dMq8pis4TW19f973/Q0j8v8oZsSesmtR2e57IQUhrtVMbOp+e8HqHKqdu2
         kRh97RhK32IyhyowesBN4IT8qBz3sYw4R3NP4gQq+LEjDe0VarlWsf0wFbRFtT9i1dmG
         qe3yUapbfsZzPC8CRAi3wHZGj7YGxwL4VH15TFJSnLsi4wnxQkDubMfQKJQppoiMaBIj
         6bdA==
X-Forwarded-Encrypted: i=1; AL+hErF2kDEmvZI86MHwejhM3SY6MeLHP9Hem78JYhkbJ/+DOBpFsXq/NaD01dWUed6zITiFIvfAlB27Vcn/5Bltm1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIh0svn7wRvt7RVuvx0vEDYog7OdENkVFhKY3D6EpZ4BwdjLNq
	3lFT38wzSr0PloI2rlPx2nytEzZKdLwgM03B8j12JomGpDVj0x53wddmMDu6gQ==
X-Gm-Gg: AZFdTZfxF8gLCBQhmGMPSzEBRvnd4HFsG+oZa/0qcmadNejKbZ0KyEdfkimD5+YjmwY
	x16goX045U9w2yGbur6yRcs5TE8Fh9vzwDvtLymg4MypJw4Yuy6Rbp/AaRFxs/S7ovqkOrfvkRH
	fwvnqXSaIjimsfTbf7cW16EB8SZSVF2GCRU9+w4AJKFM9jF8EpeYxwE1+VLQhZ4d6ABl8bYEMQn
	vlCxsSzqKwP0mrV1ioorCnxV1Qg4MZg+YtMJHDiRAicFmZljKBVljUVLV0yBhIFPmZkUw6rb3St
	iVMyxBlrfGVUdbTgSxm+vUC5rpWAmh3OiR85kY6ou7udTfEuhzqO/CxXzdQwzmpL8CMM/Ya+lr1
	uBT8yWUZztp0Kb6q3Z81XXXNe1vlNCUsW+JIy8BnnI9WsmAJpAOiHf/hND5itAfHjhB94TCYh5J
	KwEvyg50NzRAKKMcVT1rW6nAscJL+TWnUPeWEmixFmEYjl2WmhzE3Hctwrm78olWyPR63BKV2O5
	ZrS2y/5sFXFBqArTbEySykEdcrilPFLWjAKhz2RfQLccu/UYgbFhbmCUAbOeIT0ntWPAcqWtdEJ
	2iDsFQHWBzoA5ypKhR5I4ne1bQuolqfEnT5kw3DPqNHlEffF5a0VXjR33qPfoPclpX8rB4Zih8w
	=
X-Received: by 2002:a05:600c:621b:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd9e0efdf2mr42280265e9.9.1797527511913;
        Thu, 17 Dec 2026 09:11:51 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm2235475e9.1.2026.12.17.09.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:51 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:06 +0100
Subject: [PATCH v3 16/27] selftests/landlock: Check errno for combined
 VERSION and ERRATA flags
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-16-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

The errata test checks that combining LANDLOCK_CREATE_RULESET_VERSION
and LANDLOCK_CREATE_RULESET_ERRATA fails, but not the resulting errno,
unlike the other checks in this test.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index a6d355807dab..9a1d5b8aacb8 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -136,6 +136,8 @@ TEST(errata)
 			      NULL, 0,
 			      LANDLOCK_CREATE_RULESET_VERSION |
 				      LANDLOCK_CREATE_RULESET_ERRATA));
+	ASSERT_EQ(EINVAL, errno);
+
 	ASSERT_EQ(-1, landlock_create_ruleset(NULL, 0,
 					      LANDLOCK_CREATE_RULESET_ERRATA |
 						      1 << 31));

-- 
2.56.1

