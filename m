Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527492;
	b=yckcRkFeFNEIybYCdk8CaF9QxRO6iUIULy4TtcRkWoniOLhTygG88qi3Eewjf7eRvI6k
	 OHrsbWhbVFMy53LTEuLakPpNBthiA6XSSV9yRybWvOF0dPkm8PsIp7SNrFkaPIUq471R6
	 rHFuaaW8iFpnV6oYv0zuuO3rzsHfp5whcaYJQQeEVQLmKfa+EQg27FEmtQW7TmW4gbf4i
	 Ex2KjFnO+cDLl4FnNj1Q1RLrcXD/tg5D4oMh1r+gvKyG5mf/y4Mqlm67xk10LjG2adq1d
	 Qk8YuQd+OzPySYzYtzo3VXBmoLhIGf5ljXQssjNJmcDAqdQo0W6OaiwUgubHuRmEh7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=b9tuEJM5R1+6ylELPIWk8kJsKJxf7IQcxYuE5tIqN5c=;
	b=JTduN0dIkDLYwwyhMHZPXGXzQ/G5LmgJifZzwBVwrORHo3p++TmlieKV73cdJ7Vwflrd
	 9s3arF0WZFFixzBI8oXuoT9qLU/x7O3alpR+tz1CQOVucoT3Otc0pNXu9xN3mf6i9AMJv
	 0LsFMsJHstENekxf8zcO2sl3eWp05jCFAC4oTM1tDKS8LUiGx7lu3IoLd955vWBuiqRc9
	 PnSMnsgsxs94NNxEWUblarktFLVaMs55H9W3BJyqiXRi9R1t8m02/tWctxkscqTGmVQSi
	 NRpZMePYBC4wTc97H1YZXlrjkXk6E0guaT/WxCOf3EnWru34PiXEYsFJErd5e2hXexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upme29bR;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355FC606A6B7
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 355FC606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upme29bR
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so8863155e9.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527491; x=1798132291; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9tuEJM5R1+6ylELPIWk8kJsKJxf7IQcxYuE5tIqN5c=;
        b=Upme29bRynwk2pt4Q0GADBvDaAnb25bG+0z4P/EMjZScaTa7rnrUzZpEplOmltdZ7x
         VPzj7fxulgo86clIBd0xDBxT9LVCHe4xC8RSU93wz1QD6PHVTgXcWxGO2qUj3mDtL5XP
         RQT6oJDOno9OaGBQYCWUnpQ/f4VRAB13+24+Wimr2wJqOaDuI0aN4Q1iQhPjYLAZq78Q
         nrqxRALRgmLxHptZ3DVjdUWSzdxi1+E6l2Sk9wV1qvNLjFuYmrHroCG27kciHHESu22W
         RI5420NOu0ntc1nJsQuXvGlRzdAFaFp39Anrc6tJGz9OpDSu16CakBoQdDDaQLDhDUh+
         Zaeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527491; x=1798132291;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9tuEJM5R1+6ylELPIWk8kJsKJxf7IQcxYuE5tIqN5c=;
        b=SKiM9ns4in/y3EO9XRBDkZU3nnk6ihDg6wv2+UnVIJOdHHy1gY9SqUMnd5dN+I/JIw
         +d7ZqoSV5YPUj+yEkc7t8q6YDDh/qcbXdq+0T/3O5a7hsAfNsncwJYZH4P3xEBZS1vHI
         H67c3HE3W8IqYgBbTma/5PDMSVCoGQe6fbU1jGulI9i8De5NLbr1YrrZBaXi3FlpY/9z
         N901suPDBIa+yiWEITccu61pCZNr++0GTl+OrBZAtCPGvfwUKvw/d/raW0QakIwJ5/6X
         1ihwdUSNQwTRd78jqMARBmHLAl9NPkpzlfrY5hjhKHL98ookKsUZvfDcf3+sbYlm8fR7
         +/tA==
X-Forwarded-Encrypted: i=1; AL+hErFUfx/Fq7KzXfCrLVYXKNa1izRvU5voCHX3SP37zkpiwjv8LmB19XftJeNnwggv6M6PRWXOwIepMLlc3ixz+9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uER56eHt87YOsrgKJOytQ75W7PTdc81azHEUy/mGqdp0dvQWoC7
	HE1nX6QzqKswZvcNY/fgxCmY7AK5Su8sHMQpQdlB7l8Mu0btHlfV8Kox
X-Gm-Gg: AZFdTZdhVJqwbq27JhJmVsKWxL9M3o4LJY6Kiy9llXRZm+yuxAGN0l5Kvr4gTM3Zbz6
	h8Wt12I3B2ndMNCLXl8ytS/1Njcijs5bGnnaZbA6djhjKdv6F1e/6aIfesSTe+nGxLRB3vU89D1
	83LNbyK9jEdSUtTIyFmvNdLlwzzdxQKHkglXcGArjvUqVqERLl40DKuwHWiHzHTJ/w6ckrdooX+
	H1N26QnsuTdZFHnwNTngzfxOr9HXHmSgwKSW2oORwW/BAXjirrnCy40yc1RQ8vp6dsu0N2nskS1
	7b1W4wMr20aCmwIOM7uH0txADveE2iW83XUdVsFp3mFA/LSyG8Dq6g587VuRSPFPc62PcAg75lW
	qp1bN0Sjt5tHzYlI0n8zitELsyBjYaERhAijh4tEyNEvnKrcNlkY7agkuYTv6NW84nLuhusKAWb
	0hJYTXNv4oHSj/CeIIbfHmQxJpGInuxp6DdJU1eKQiI7YVr5bkzx3aQUG/1rya0bEV+nvwt61L4
	roKYR+stszR5ipiyoTvjvia72Rels6SPESLTV8tu3PH/LOz0DScO+sxCiqiMf4QRZKRc/2GTyIT
	GOyXjy95Mdn+DmcHby1/X7ar7k7BqGAacPKQD3Gw8x0U0td2W9fkw7gdj4aRa2+6lAwID4rBwnA
	=
X-Received: by 2002:a05:600c:8b2a:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bd9e0d8af4mr49807615e9.27.1797527490509;
        Thu, 17 Dec 2026 09:11:30 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3687802sm2937265e9.2.2026.12.17.09.11.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:30 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:54 +0100
Subject: [PATCH v3 04/27] selftests/landlock: Zero-initialize the buffer in
 inconsistent_attr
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
Message-Id: <20261217-selftests-refactor-v3-4-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

This buffer is passed to landlock_create_ruleset() a bit further down,
expecting an ENOMSG error.  This is only guaranteed when the buffer is
zero-initialized.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index 89c0d96607de..0bf8632b725f 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -25,7 +25,7 @@
 TEST(inconsistent_attr)
 {
 	const long page_size = sysconf(_SC_PAGESIZE);
-	char *const buf = malloc(page_size + 1);
+	char *const buf = calloc(1, page_size + 1);
 	struct landlock_ruleset_attr *const ruleset_attr = (void *)buf;
 
 	ASSERT_NE(NULL, buf);

-- 
2.56.1

