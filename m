Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796753876;
	b=jDFuc9bu2Mnhlp5gKe2IVYLgFzHEk+885S8Cefk+lMaeN5BFcbTtGWf6+YXugUIyCA7X
	 09t0s3npDLFl2yX4D9jttXDGFswLIh7W+sL7xhRSW3BMbuw8tEzjWuwisBc5ldGOrVNzd
	 b2o1mKFdqu/McEgieOi6F7DI6Sz2LsTZJW6iShmEzSnA8kSjlJjbKuEvTq640Zw09m079
	 IeRp9gZ3whsSEJjzoyMsY2F1Y4EXzt9wrmnyyDDwBNQLiOwhdrE7RsyLTzLLFXfoThICX
	 DO7VP2G27tNv5miFVBmT+zGFfL4otPQjs/SjcvEYhMlbvqYhB4vUF3YEZF2uA/ytWQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=/QkTXMPiXn/AUKJtLzTR3eho09bdwkjNLJGbVwA6JeE=;
	b=yCSO7VVjJa/YfPWPt5tdh0ylPK4BHRw1+uNAIY7iwu4g6L4mGyk3Rtv+Nz9N6zoQtEu/
	 QfN7bc5VpPZsd+NckuGiFDFteR1ywYqZMIUeykFFeq6fWaTGjwIgFIwJBvc+eBNgvFid/
	 wfMObqJOXMMPMmuYB0bgspWbnAUMubU5UINbSl/D8v/KrcrN3J2fyir9WPFdO01let4kC
	 fY5Ee2wu53JvOerQoonjBkteNCBhyJT79j0OMD7QjixK9fHAsEFYIO80Mgxe+0NBjFPn4
	 tKQiSTTsnRFK2TzURC5hIAZhNnpOOi7kOmm0Wk0roUbfynTxchg20+/mAAHROcdrxrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=YbxuW7lh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997BF606A335
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 18:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997BF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=YbxuW7lh
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8I6Mnd966632
	for <linux-kselftest@vger.kernel.org>; Tue, 8 Dec 2026 10:17:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=/QkTXMPiXn/
	AUKJtLzTR3eho09bdwkjNLJGbVwA6JeE=; b=YbxuW7lhbHEdoX/DMaDjlMn+5DX
	60bYmtW1vqtyVTS9YwdjhjzkUfqalaXG7BRO4bgXlf1O/KSqtOyHSeVgllJ31hM8
	ngvyNHPWfw2garbLUpnTA5UWzwQ7yFHOt2/xnBsymPU4Wad3glM/uLIB/86r5B10
	Y64EuJg0YvjUQNU/C76KSk9nq3/bAmCvLkqb2hJVJHtpenz+oopfEVZN4bQrOsrk
	PJU4MHNuF3MQJ0+y0ZUOsmA9rNArFE/y/P4vrNpkttxjMOo3C2O6d8KJddyCdPmP
	Rv78nSae8/xQqAIzBNbM3K0bcFNYE0XvV+MCjMiKoGREtzrHIhrI1o6NGqg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jej982avm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 10:17:54 -0800 (PST)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so1025335ad.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 10:17:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796753874; cv=none;
        d=google.com; s=arc-20260327;
        b=nS+TX8DjDJ/CPjZTX8lhJ/pnIg2cBGw9Z5BkCQkF0QufnM98dNePrm6EVY6o0J+gjN
         XI+6sHmez25FWfPaFFshSc1AvFjVQrOx4TbEUpRyIndB7WXKwIseFzG2s7LEMJqXVExu
         AjJb2t5N5hVUt5ZbK2jptGTXUDvOWZ89Hlb4HaquZw1z84IkpZEzBNQ4P+SxYeB4ahiS
         dBXZgmnLcIzu1veiy9nQ8gfnZfZ+u1D3omaxYEWnUCTqFQVgOxGZuSJU+MPTUpYQzs1H
         WUJy1271v0z8CBCPtW9MfJ+vQQX3ZtlqdNghzlWzRPG3+fWJSkDWTlyRTsYM2dc8q2aD
         894g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=/QkTXMPiXn/AUKJtLzTR3eho09bdwkjNLJGbVwA6JeE=;
        fh=G6WSeII8kHaBmEIjbozv0lTQLt+MUbRPH73RQmROW9I=;
        b=mSpeDrtyeoRmNXVMikvL/WO9mhqcK9CySkDLEqTbVRnIxxUc1gc5yEO8sje1MhxUX4
         G38AggiiMzCsEpaTK2+R1Ts0OojiJYKEm8npUnGpF1RluLCqINchKA6haLQPgkqKNcgm
         CJ+Ql5yg+IlXwq0KcP7HYco4eHgASsoLOX94RiccVfJdZ6ZuEJ28sZoeV2OINsmhOikP
         pYrXijWON+4Bhe/olWOVPbtEllJVCYM162aczEfffFoCNiB6mK4hdUXGhWADfGw8RHkn
         vc6yFj9MCSRCZ4FMrcHl0o8p6/qqi8CGQea4EfHUoUhW/VQ/pEEu3i75C0API3eMyG5Y
         VHpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753874; x=1797358674;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/QkTXMPiXn/AUKJtLzTR3eho09bdwkjNLJGbVwA6JeE=;
        b=02lNvU1KJ7d8ihkTl7iEZkjo9nJUZtQIrRoquXJw33sg5gIABeItMnI7IcihHbK755
         0fECrxYH0yYCCZVma69afUVBvOWeR1RQEDzDIKAU1WFkcaTQy/IYjZT+YCl7gSoV80pj
         aImxjQVCyHJierPU9O4haxIBn7bsuMxXxO/BYH3tBBGQim5Z/zhdq3VvMUITdmYPi03B
         2VXV1VkvGgTY3EsrU74D2RRq1B99pfWNm/jvu0towNyCM7wTwqzklIHip2of/tjLzPNg
         ZC36zPJXFmEiSoD68TUcvELES/Pk+Q4I/oiS9VZXx7iV67SoDHCUV691gtn4okfrX5ir
         Pbsg==
X-Gm-Message-State: AB4q+uFaj+LzjzDTDAQKqe3Ru8RAZ/QkVkTX2iUV8PGpCintVo3XzDO8
	wFlwPEauDYwBAzNdY/A8xsd7s2A27/MiTMQabWbwjuR8E2wV9mzbs0kC36l9DDhH4fVCe1d+tYD
	LawRYsfnWc163+jaV3zNWk43jbqZWrbu9/1oYKp+5DACdRS3y1cYz9z6KxRA5fLJ5dcf7MFTTYU
	cYCAO66vlLHqkt93ao6ZUZn0OhpAL1Vc6TbJe0j+Qr3hU=
X-Gm-Gg: AZFdTZdhw/RrYDmFLl6aWVQyktf/qqElgHeZwjc4zigls6n+xm4q9qC6e5zdjZ7JkiZ
	Ca7akblyU/JCLqZq0Ck/nlGfoQDWW53wy9uoLS4aFtAwjcQHFFSeiZM9pPTqXv5/gpFo0oVFs3I
	i/BP6XEXvEETwU/PD7PM/dM7sZ76yKIrAen6e+D6+sYnij2NnilkxvT/OCqS7F2cy0H7HkD0Q7x
	hN0qk4fNi1cTMQ=
X-Received: by 2002:a17:902:da4d:b0:2ef:de2a:3bae with SMTP id d9443c01a7336-2f42c572479mr98055ad.30.1796753872807;
        Tue, 08 Dec 2026 10:17:52 -0800 (PST)
X-Received: by 2002:a17:902:da4d:b0:2ef:de2a:3bae with SMTP id
 d9443c01a7336-2f42c572479mr97715ad.30.1796753872335; Tue, 08 Dec 2026
 10:17:52 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103001143.246081-1-toddfreed@meta.com>
In-Reply-To: <20261103001143.246081-1-toddfreed@meta.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 8 Dec 2026 10:17:41 -0800
X-Gm-Features: Aa3M54rzYmkeAdmHqbaeZwz1p9dD_varkeRzeN4RCiaJ2HHSLRcEXKMOAUcEEnE
Message-ID: <CADh2yMyCE98jM_wyM7yEkun3hxV2-r4+QgbWbcjwNORmj_-xtQ@mail.gmail.com>
Subject: Re: [PATCH net v4 0/7] psp, tls: don't send offloaded contents in cleartext
To: netdev@vger.kernel.org, toddfreed@meta.com
Cc: linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX/d001E3c+9PB
 7oF5mvW9QRZLKFT/Xl8P1XFEKLXwaFn08BqI9OtyJTidnoYxh7zFLPM00EEStSVs+a96+FLEnrs
 ylUVukeVXzu0EJZAI0kRL5bMkXLZDE4=
X-Proofpoint-ORIG-GUID: 3BdBAONXqNcr7vczk-kTZhFP2N91kRgZ
X-Proofpoint-GUID: 3BdBAONXqNcr7vczk-kTZhFP2N91kRgZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX/0i3Pw0HaGQO
 qolodzz7FFrtAlGmZLk7G6GDLFCpfSkcGmjPEaPgB+Tra4PVEs7WFMexcfPVVFnZWgOY3F5iVwt
 f003DQQqPUFUy4ExOckd4F/6f+4oRhaW2VznkUzQ2Xt/HfWjO+kpnEh2klU00tSUjVmZKixnryi
 tUPU9fq5c3hd0zO0+YbdqRdYkWTlKBZePQ53xuWpVkqz1kbl3ZUaSoWVUh3KcY6jcVX3i409s94
 xvJr4ZlkesplzweHxE10F2PmuJcdKFwhnpfm2vGobgIzNyN1Y8mIGy4lNB/d+RGHBpT4xjYG6Gx
 WPQUifV88laktoX68ug2WBPthfydV7HrdVlOw+K26AGSYeYWrNT6MheswNNxPSGyJwoEDHgYBqW
 ptfUDY6D/2HhPIrNswNv7XMT8Qy7Kth4dTwcqYXcrbWoOwEMitXOoSIic2KJWJLVNHsVrSYKxY3
 lZzvc7KyA2uvobxUAJA==
X-Authority-Analysis: v=2.4 cv=fZo4WEQF c=1 sm=1 tr=0 ts=6b1849d2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=Kl1t6K5uzBFtH4BB5mwA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01

I see the build errors on CI with patch 6. Looks like these errors
happen only with
gcc 13 or newer. In any case, I've reproduced it now and will fix in
v5, along with
any review comments.

https://patchwork.kernel.org/series/1235064/

pw-bot: cr

-Todd
