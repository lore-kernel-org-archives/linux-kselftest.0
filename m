Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336578;
	b=fqNJ16Dsk3i2Luup1aFIWlzevsF20ZHIGgCwT3eC4dVfrg3eqfEmHjJwbC55Q+PcU3F4
	 KK3umwxeo6tK2h3IbZU+LegkmfINvuMYXBLV3n3ivJrL91q0kQbsNDy1IXaB2NqZi00+5
	 9jKkMh+bLUMvFL/lqAD5zKLqJ71nLYiX+LTsY3ntFAyOC1NDu31HGOuQpxkzK1zedqpfT
	 Uc2RALL/5Q8GSMukao/bIytHhhydt6GBf4fESXyhVglqFKwa7CYUmlUlfGlwmfHN0Cedl
	 4niTt/N2kbemXqpLCc92dC2UalKZkY1t6bg+RFrXQXrkalhW5Ocz+0RMTeotPTc8N0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6SKRrZ7NfcLE7Sn6vOPMY9QPUgEKwRKiAFxT5H1s3bU=;
	b=gD84X1uKubaUTrOF3ug/TSYcKd0nOJ3M14ytQWVgEUDBAhtrDXPfLnUdvjNL7t61pj6i
	 nhP5xHxTnoD8Esqsb2LPmrmtq04X89ZWf3F+qe6618YysTXvDql8rAvvAL6dSRrvx54pB
	 LNo5aMw88eXmio+oy2blzwOvQwd2I1RYptZCZ1UkhJVKrzt4bZuOWLoF3r4VgP66Zo8DO
	 FDoJaJsb/zDvRvSF3fcVn1YR78jb5LuNavfTzrbo/vpo4u2fznlFXlo2VgvFsXX9ZiW0E
	 TxZmorwoTJzdF+YvPtp49GeZjgsYOGflv/zLwxSOKpSr01513prTrPlmg4Ws0kBb7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GQdEF74;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F27606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 01:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GQdEF74
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9524f0aecfdso551077485a.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 17:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798336577; x=1798941377; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6SKRrZ7NfcLE7Sn6vOPMY9QPUgEKwRKiAFxT5H1s3bU=;
        b=0GQdEF74EdixwVEt4+zqPckqIe9iR10gahn94wD7YASeb38JnnzrTuqjbgLJgu0mZ/
         vNRK46heWEpWOoXTCHMZuUN+0hKB18u2PNVtfr1XDOFd2MwQC0Ti8kox1aq2AlE63o7w
         8YB0NI/qNwzZVivKU3T1lWWXpMyU8mCGNo6XeOvDwQrckCgRAzP3CzBGHD76wxmwIgHt
         tnIFb5UTI5JBWYOkOEmdaytB3jBfSYUTvuRrIhZrnWWKw4n+QrctUb192m2/klaWeq+0
         C8PK2l3Qfi1siGvAnsKvOX0O4boByUdv9koGydy4hFNe1nxB6ft2aK7jewiPjN+clj3e
         y9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336577; x=1798941377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SKRrZ7NfcLE7Sn6vOPMY9QPUgEKwRKiAFxT5H1s3bU=;
        b=MCiMZmrB7Fb8GFVAv/hrWTBzsSuevUel4XBNyFVND+PmtNLWBhh7PHvdNA1WN3h1JI
         BjHWXfFMyHUKRQemoysKr3FQ2Lu+5hy/ZHA/tc1P9d6Q76++HTBVCktg2Swn61Sx9IOo
         i39+FWX6Stwl3BLdraf9aq5yA3aGoa7FoyaOXa9Sgq+0RW0pgfyxBtzqfQUXaKx0rVVg
         De0vFjK1EQg4FSYVRt6rs6hraV4XsQZdtJlISsRg3gTSVGXc4f9hv3Uce3A3k1BgiGVr
         14XHJXUWQkEH+T24QCieUnyc6O7Pzy30tNUwD45sQt7v7vz+9eoMqez9NpW/SqTvzGoZ
         TuYQ==
X-Forwarded-Encrypted: i=1; AL+hErEfzPNq8qLLT5H1JbNXKHQfxsY8N3qsrrpLhzoWfOqlswmA5BQOIS122d2pW6cr6ANYWUZG7RQ8Kf+YGzvg5vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbpWuWC2Z2IGIxPpmfGSmgjWLh3U5mDJk/mp7o6pKjwziDDiiN
	4IrWXEv6Lq9hkSWySr34bh09E1eUnBMAiHSL8qBC4UC+Iodb/RaOikTs
X-Gm-Gg: AZFdTZd7b8Jxi4zitIZIKEBJvZgKOFF1O21h36/gqrhvVKEDH++zqEvgI+8Gx2QyURd
	/Bs9/f9/YCdkQQQRXlf8C8ZMUwRWwAV1Gde4uBnwPl1T4fzFt/pID3BPpqZQItO/dhJsCoyDKDH
	p0dUNAKvq/rA2OuromnlNNsVeE/xwOOGjJeFJJCyrIzpxDWITZy1il7lczCQlPREQDtX6rm+6k1
	9tx148yAjuev5/SEYJHrdU88rG2Bq/i0IdoZCqM7x9JEZ/72yutTddMJCgr5hTeT0jCUP2XyT6q
	ZDAOSAovKkZsuU0Acsk7ZMWWjT+W/znCE6MOX/kRuPUtqGIbuDFGt/EqH35ejc7BNGXiQX3IWdE
	KUy34+LXZ6MpQYq/aRSB4V88A4NJN/PXQQlBRTg6rg1AKUPfFiolQnJPmqncZtUSHmjxtE70tvd
	vx7x0mJC+EKB/fNpObqiRCWUAFrlmOgf51BptNUeDbx1r3urOUA+Xb+jDhdOaedumCKdnoEDOtZ
	XxcR/Ai+LP5vwFLYYSLQiYTaNcjpVQBl/VGHfefRLOpt3ZFanPZxrw5ITPxqLS49vv3CK/WwJ10
	BTWG9qo2S5z+UolaavWHkfl/HxNZ2Q1WvjTk82G66mVF5PHGe0ticVtm0nto5DlLAVNeDKfRtUP
	cZwWXpK5kLPPeD4eCwf6/dHIG
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr3168197185a.53.1798336576833;
        Sat, 26 Dec 2026 17:56:16 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01cd18asm1863296385a.41.2026.12.26.17.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:56:16 -0800 (PST)
Date: Sat, 26 Dec 2026 20:56:14 -0500
From: Felix Huang <akafelixab@gmail.com>
To: Taiqi Ding <yinshibai114@gmail.com>
Cc: Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Brendan Higgins <brendan.higgins@linux.dev>, 
	David Gow <david@davidgow.net>, Rae Moar <raemoar63@gmail.com>, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/tests: string_helpers: Test sysfs string matching
 boundaries
Message-ID: <azBvzn3c8qHeF8is@fe-arch-pc.localdomain>
References: <179829001994.15208.2866272516152050934@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179829001994.15208.2866272516152050934@gmail.com>

Ran the string_helpers KUnit suite locally, all tests pass.

Tested-by: Felix Huang <akafelixab@gmail.com>

