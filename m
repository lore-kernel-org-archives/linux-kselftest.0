Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527525;
	b=uNAWJrkDOrqHswFR4UgL8wGDKiEEh+gIe9/DEQ744HYL3VYCXaX8cyjtqcsYoYW5pU4F
	 XIv49E3M0YAumBowVqXGS1HTrGRLo65dD+vWB/CqcLXrjiKYIBUSENtil2J2GNen9ylIg
	 EiwTaOzswGtlLQHwea138t43SP4za/G8iBQ6rr0/246MmEUoNGeZDQUFHaFynj8rUcXp1
	 41JyqJS8ddmKKAiw3VCWxntmFpP75aBaSWZxZVZXTYGZ0PKvp7rOvp9nF2rEqtqlPVOvw
	 sA+GdDQRm6PWQFCmIxCX24gSSHE27D3JPz/+7d/UL6Tl+MoEtkl6mfTKi+c45+Q6vjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oDolBZtCFULh6OywXhcAW3ldxKQuE0RzuAcV1N/ZN54=;
	b=Hk51NcAcZZYW33X04grmsGvIfJIbWcBYj/jd/uI2uVRga3+X3+scNYYK3o2orlEJ/78/
	 dcsCda9bfsN0ge5Fsto1m+k6KPSOMzMTdK4LEONK+rdqk6q3NXNqvgglDkCR5FRiugQjZ
	 Cds/06GKGQQaWYbRd+G2B3u1PDL98Me5qCDP0uw7n0shzGN/duBp00UK3IEvMfGJQAs9/
	 qLhAvC9KfbsBA8jVjDM4LL7La5RpXe9ju8McGLxJ+SZd+Yd4gPkX5DCU1ObP2ZIC/7ouT
	 oFtR4Qte5UdYEb7557zNJZYf1YIoy9ZxOy3gIuVxAHcDESTFdFjpJixuznFbnVpssFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4OTmxU2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80714606C08B
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80714606C08B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4OTmxU2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so8308965e9.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527524; x=1798132324; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oDolBZtCFULh6OywXhcAW3ldxKQuE0RzuAcV1N/ZN54=;
        b=g4OTmxU2TkMjzfULfHG95gGcTgtdO81+u1eVXgKe5u7eErjkqzwUU5FOuUI6jW3wou
         DHoJtlH35aUBBckhFHrEFJL3/jXYppuiwKrihq+Ul+Y2K8vv/Vb4RYSEiOcB8MKoi3bB
         +g8I0v0ffFOKCxISfuflfQlMjXp73EVpgtvvNi1YTY3Yy9A2+6SVcieZgxIvx6Ix467a
         ypCRuxyy4PJylq2weKoxRH7teaT0k54bx0a90l6++AabfRTIxGDOGKEg7zhbA9q+dKvm
         BdRJgkfTU+TFRBlIKnWGEPy4p03Sh6sCDHwP8o79dqcrPYelUwbsCBlW/zJjLCwHOj1E
         0yoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527524; x=1798132324;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oDolBZtCFULh6OywXhcAW3ldxKQuE0RzuAcV1N/ZN54=;
        b=qbcZZrvkMzfB/V5BkPpFyotFw2UIT2PKhAwgsARaPnk+Hu7NyjJWFT8A45sGrZuzC3
         /QsC5rG5CvR+jFpUcA9wAl4i/ZpApc3gPwB1CYXDnToLGp7uUByADVR89tXRA0Oq/2Li
         uFfchDeNEVkqw/J7qKThCYDf0N/DGYaldLYnt0cCV1gKfvam3RitI45X5osPOSnt7Jb2
         sZwodvSK1v/fkwb4jABcFDEpyUPKUslzLVr7SSIDxP/aLfYs4IMKTol/M5uHxkCZQ4Ks
         fYMzH4RVzgLlMSXmpoV0bEw2lwQKxP8/YyxMqIxvtNGyBI4shH8LU47FEpku3MfgQpwb
         E7Xg==
X-Forwarded-Encrypted: i=1; AL+hErEGcNjTOz+XA5W5olZbL7a5xA2l+z9umsF6ZY1pJmP/YhetmUtDXwOz9tPypzjL6Q0UhCMrkQS5AuhZVJ6NViw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7wNPwAs0ty6+w0+VibCDFrGyrsvz3sfwbzvGlyseoaSUBSz5j
	oGh2c3TjzsUi0iywlQfP1mazxObUD9umCknpAuaOOwz45gLlfgqQCSMlBrbD/Q==
X-Gm-Gg: AZFdTZeJsGdkzR7n2zG9QdUXYona8SYiNqTEeVJKJtrixlyt0igTu/pNNnPFrTAsTCt
	ONQfNd5L3peP2pzc8dh+Ho0hIJErk/U/xNxw8RlOt+2pex9cxHQg0oSF2iP2W1Jjvrv3kqDaj6I
	AFWocCnNRU7zozkiFH+C8xGgNn9NYc0nhqZUW7EZV1VCT9ZPk8khct05GFR7B33GbiIFUuV5d9q
	W/Si/DTICqo1T7iYZeRRJrTxDnIeohlnIGpL9ONwAZDVeR6vdzdNnhwECcrcdJdj4dJ5wVHsiv3
	a6M+zI4D4mZC/PMzrYgkDtbEk5XSMYlZ/ItD8/4o/BmNnRVVVecHEim1Jq2NH71dFjou6bzaMqP
	VXNOgIoAgzE1mqOem4uOKAQSg3JRT9wzDVb70qzOFY/NXGracbjCK28mzHpvWX53llkzQGJw/74
	XW3uuk1PEcmAA+obmN8Lpcc5VZuYzAbgmbBfN0O93H3Y+251xxWI12GM/0jinfsYU/TyVHRvyU8
	uNOiMjDP9ulJuLlaNoIcr6iIp56Pda+3JDNqnmwZkE4SkghIGINB8sHwmO0SiyeJMYHgJ/Sck3G
	hDi3WjaWFFbwp+BVMRRNU/6DT02dWZtTEHPg64KbUTfeVFdcWef6ksqfn1DFJnA3nAn6NExqrxM
	=
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr41442235e9.18.1797527523949;
        Thu, 17 Dec 2026 09:12:03 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda368faffsm4985775e9.0.2026.12.17.09.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:03 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:13 +0100
Subject: [PATCH v3 23/27] selftests/landlock: Fix stale comment in audit.h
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
Message-Id: <20261217-selftests-refactor-v3-23-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

A 64-bit hexadecimal domain ID has at most 16 digits, not 17.  Size the
buffer accordingly and drop a redundant domain_id check in
audit_match_record().

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index 173dcd1088db..d23bb2ad3a30 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -274,15 +274,14 @@ static int audit_match_record(int audit_fd, const __u16 type,
 		*domain_id = 0;
 		if (matches[1].rm_so != -1) {
 			int match_len = matches[1].rm_eo - matches[1].rm_so;
-			/* The maximal characters of a 2^64 hexadecimal number is 17. */
-			char dom_id[18];
+			/* A 64-bit hexadecimal number has at most 16 digits. */
+			char dom_id[17];
 
 			if (match_len > 0 && match_len < sizeof(dom_id)) {
 				memcpy(dom_id, msg.data + matches[1].rm_so,
 				       match_len);
 				dom_id[match_len] = '\0';
-				if (domain_id)
-					*domain_id = strtoull(dom_id, NULL, 16);
+				*domain_id = strtoull(dom_id, NULL, 16);
 			}
 		}
 	}

-- 
2.56.1

