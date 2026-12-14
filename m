Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275323;
	b=TTw2fY8o/Jl1xct4fUlNRY28Tv4kWc9VDrnwcnzFEwMhHg5vWo50p2RdlgewxxPti3BN
	 TKsDjP4TCY6F0XteRoHL4hhqbRNS4u8pBplwCf1ALIHT5JZjHu/xQ+oCgg5JfY9lScx7k
	 W/Zic2bwaNpomNFqsu4E5ZPNWd2DVFXYzagY4FrOct6LX4gMLGm29Jobni87wLbzY9/me
	 dLKe53hdAyJ4W1sVo17DwNaxbbxEnCvPZhgBb78XNzjgA37fgwx/JkjQygR1bFQyhWS3s
	 vCoY3lfbPVTJx5x7CHe4vzdzaRqZtySYs71q+Dp7b9kHbJO9M2ezJ5bbC1iNT711sXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qs8oWdEb3CbVG1hcPiF3jEuBr/5LvAsCsG2n45kDpc4=;
	b=oCm6wuP8qO8zb8jpVXKI7uyJCUG571bJA+8hC2pCBrmfy/mc9qV4RldIVo0/jrnNckNt
	 QZQkIlcaqvC8+METjHpIPG7/Vrhp9S8xUXjZD9JVQSYYrKfbKm9n3GB0gN0igkYYT4k9J
	 99g7ldYWfBPjceiylwqcczmoYgj4YKxVMu+muyQWA9FEstXfwuE/5HHCD56DkJqq4c1NX
	 U0k10YVpjN3drRzd49vm+fX84g7F8EfxaGsq1kwtHUm++5p93+S6QJpJWokhtao39lg/X
	 FjxLWZ+w24m9tmcdAOlIX0rW1I9ezK5Y2xTR6sOwjXTWTOtNnelmHC6WRSZhvnyAe+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2B+5urG;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE50606A321
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 19:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE50606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2B+5urG
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f037bc348dso29538805ad.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275323; x=1797880123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qs8oWdEb3CbVG1hcPiF3jEuBr/5LvAsCsG2n45kDpc4=;
        b=F2B+5urGhzsg6F91CeR5q3XpVKVxPG2+DOJn0ZXpdnUe5Z0lihT5/rea+Ln5z1Yj8T
         5Rj65CgwEZjesXjkrbon6YdHSImxk6CXhK/QCrbiP32/VXg1+I5+0sh5XHVIlEFp+dBX
         6MRS/9wsXhtj5v+YZtHLQMNcHt/4HJr2aPHmN4ZW7fNc4C8WZEbDZFZlpgdlmk/MNzI9
         Say1wplUXw18wtJV1UVFaG5brnVcXCXIxOZz57Ro8/t9wCuqnx45dSvtYa/DQdgIA9dP
         8b/XEIzF+T3v4YdG0illS5TaD5qQegasrEcCX1on7TX3xB8Fdyn1J5s39jJr5qdVc2NO
         V7Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275323; x=1797880123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qs8oWdEb3CbVG1hcPiF3jEuBr/5LvAsCsG2n45kDpc4=;
        b=1SxquKjIck6sCbHBRpJLLJb74BHb+NmrTzxJmgwJNfBszHVXVzA0OCkNW39sW2Zb7M
         PZuaqUozShpGIXJSqxbYBBCoQada+Q7gRAQGpcL/Qn5VfB0TcWIy2lljxZxjUh79E+eu
         TvsZBTLx67N0TZnYKexWnsXxc2ic7ak4v8AH9IM7F0PNxKYOAwyFKvlFD7c/xxCoOJ+U
         ZBGaxd8w6eQaas/Mh1g7kzBMeYNN5jNXq9C5uWJD2PyxxGXVrUJxySXkTj9XfJeRQDjt
         lhZ97pRpiYPSPj4RCACGSXeVSNB2nnsDl3Zjb4vrLrKD/rbMAJ4wih70VWiKW7LQOrIR
         VZuA==
X-Forwarded-Encrypted: i=1; AL+hErEi1sCLrbW8qVwUJXTPtQupFGWfON1Jq+AlcVYEChjfcyuFRRDMjzoYTE2alPxPMoY5ytIQl50fpsxPg6XwaXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwN9jiiqArZe7EWHXsE+MmdHAigq3Q57GuXYC+caog8tyhvcs1
	E7fm+LR8VLR5mK4GTPBDkrF/6YS9N95z9P/4/7bgG17qsik3JiBR7oxr
X-Gm-Gg: AZFdTZeti2LQDBR/wu+tILs7sufbODIGRN5sOqxU9+q8fcXwGW8VAlX2peYflY6reJ2
	DLZIZkaFwQLZyexfBG1K3bfoqjl7b8EYhtGKhP3kBxujXFT55NL5MS/3voR8NinlEZOxTxIrtP2
	bFCS0OJNoTzwFFLl92ebXc74AkPVfXbcZrmFv/OoNTft65m5A/EoyADvy72JQg2Unu6MHn2INhF
	iPc+Q47dm8+mFljL1buP+2lxRwVCHldICRTxmiXyzAUXRkaSlKvKuIYXDKaqdxlWULX+/U/eT4e
	UTrv4QdLEYqJlcNuMAq/6zqQYrosG51Ou9i2g/KFZzIfkd1+k19xlqPd8R8oRD/gXseGdBKAERH
	O0FyY7xxYUK/5cVeDlBzqEtSDyj0hX20ZMdh7yd6goU3I9LB7jgAMO1WTuQ0EanOKEtPSu+jX2K
	EWttcnHNllFM5k/BpdufMaueTQxPvrQ5lZiYTsnFuyV2dzztP3jrJDxsdngy81Fms4PIJSR5LMm
	W+OMDy6c9Oh39XTFIuFuc4SzBEZiwcXskQrAFbtwFTvEOZifCe8VUZfnF7tgLehI++MKiKlBoGE
	z5QLu0kstb1RRx4ADyAUa7w3pdGXCr5fPk85brpSpUTJvwdkZT0imlm+NycGqfkTWLTgdzBACAQ
	SeDZylSuanOzBlVE3EdkpX3IQnkNWeg==
X-Received: by 2002:a17:902:f606:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f49f38afcamr68812275ad.2.1797275322582;
        Mon, 14 Dec 2026 11:08:42 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:86e6:5008:374c:ddd9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4fa9a6f9bsm7293325ad.69.2026.12.14.11.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:08:42 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: ast@fiberby.net,
	davem@davemloft.net,
	donald.hunter@gmail.com,
	edumazet@kernel.org,
	hemendranaik@gmail.com,
	horms@kernel.org,
	j.koeppeler@tu-berlin.de,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	tahiliani@nitk.edu.in,
	toke@redhat.com,
	vishy0777@gmail.com
Subject: Re: [PATCH net-next v11 2/4] selftests: tc-testing: add fq_pie per-flow class stats test
Date: Tue, 15 Dec 2026 00:38:33 +0530
Message-Id: <20261214190833.10550-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179649826210.3148.8670883871173722658@kernel.org>
References: <179649826210.3148.8670883871173722658@kernel.org>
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

Hi,

Please find our reply to the review comment below.

> tdc already supports a dependsOn probe: if the probe exits non-zero, the
> test is marked SKIP. mirred.json, tunnel_key.json and taprio.json already
> use it. Could 83c0 add a dependsOn probe that checks for the new iproute2
> support?

We are not planning to add a dependsOn guard here. There's no capability
flag to probe for here (the companion change only touches the print
path, not any creation-time option), so a dependsOn guard isn't
available. Weakening the pattern means the test will pass with or
without the iproute2 changes, hence it is not correct to do so.

Thanks,
Hemendra
