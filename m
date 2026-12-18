Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576108;
	b=R0qLBW4hZKYTi3fCSdtC/WGth6zBvR/rkMqUhgt8PjFspNXzKRkZZjgLtaqmhy0TE82Z
	 4BwPmuGeChfqcH1+IMfy+sjoqqCfbkwlV1dPYMStnPeYuH9LbrAc/vRzpivs+PhB6V+ef
	 NhQDVAuLwvjqnra7+9z16P9OLxLTabT5aXiJzFyk7MfrtcWPAuaOfNFtyTl39VmPmO9Jy
	 yw7xBryyBL+3T6RZN/MveWojtiiZVnqqujYoy6Ew8WcLi7bCrIIjc8SE5BhFZStv4iRt4
	 XVJCMwjhKK8OLKthKXAV4C3gON+PUraKfprJtp5VF2kjkBicMLIffc37BSapdb7gy3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mm6kqgyOzkTtsRZgWdLK6iE+xSuqyqtTniE1v1RVJh0=;
	b=u8LakHZgD4xon4oKIrp3Bd7xUTXfI9THvJ0jxtTohXu77t5VP8/3K+C/S5EN1BYA90uq
	 retUOO4psbABwZplLACOEyfRidVxTJGx4v+Dx0lHpIkHMXR09eoRVN5hnTi4uK6Nv4HkM
	 CPq4Hzu/AHWq0TEyFODrNfrrW4CzfI7ugBRrfqkKU4Y/chqf7y5yseDgxohah/yd6kxvD
	 yYmDYPN58EwkM0ZMXBg6mbZf3ZnGSqLZuUYeQ0dx+1fnXftaEmD4XkI+0U+QhYruAkQsi
	 G3FCk4k6OVy4xALMizUB6yNfJDVjwHba3BL1zSd8OSpZfjHI9sDfZB59iSPeVg8+2TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u90VM2I9;
	arc=none smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14936606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14936606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u90VM2I9
Received: by mail-yx2-f6.google.com with SMTP id 956f58d0204a3-681cb79f332so16884d50.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576107; x=1798180907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mm6kqgyOzkTtsRZgWdLK6iE+xSuqyqtTniE1v1RVJh0=;
        b=u90VM2I9QavyN5BX7rjSoQeWNObj3l/7PJpjvxNNo62g2CvM5y6L9aOSyiaTWz4Ysh
         NUVMe4GVKRgrxz9Mn69R+gD8TsrXBIa9sR4xPMrA2OhVJR8o35xsFbG8ve9LH5HEaoJh
         r/CIMyhIj0FNoG8T6b+PuS3X8s4te00RLTjSqwsOPdiNjMaEkFZodM+gJOSMGn2bQhAx
         jLu5EdNV7CzJ2F9GL2gkO14aDJ8wqAqJfRvhFZDKBnsMqx1SDvF2Q23pgJKnzSuxY4cv
         rRHdfHEsS39YApw+PhqP38k6SgkkafwgKGXHLm1wOFQgsxT0LLJTo473eQuJ9X/RVvnu
         eVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576107; x=1798180907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mm6kqgyOzkTtsRZgWdLK6iE+xSuqyqtTniE1v1RVJh0=;
        b=Ln0GsLtt5QKJevtp12Tl2EWoXUWv8rFWayp0l29W0+PTzXMyxsuokwJSHA8aZI6+hq
         LY0qikGNB9wvCF5ik0vIBI+1zIgpiQDjc7IYCyOIjKcjzQS1K5dCPirDnWBo1obP7Mji
         Aeh3bTzJEIkTuJpef4qI9H+UZ7ByQtnkAlW2v9U4Wm4zcTvMy7hHyqaKtIOD3Bgge8z3
         fCMytBktulO9Oi3C059FBb/B7VSQFrqfuTvcTw4/O5GVNNPkaNA456lIUsWOW8tjhXS6
         JghxMX8LDW2FrLixg6xVsPRH2g9Pvc2SwgnZixfmrojgTtXxf4Hf3GVChJH4E+5KuYBj
         OKZg==
X-Forwarded-Encrypted: i=1; AL+hErHxCIAAm9dnUbqivb49BpwglTODh02dv2bsTz5J6Y4tZ8036pGX0/IXHnjH4y3/x7nkA56pxrIZhZ5bHoRPZgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGYL50DSrTavCyP5OvsFD4D72uTZy7nwCk44CaBpWLaQj/elHo
	sCjI5FzwdOyUmsg9zYcX34thJSmJpahhW+nzEbgan/pCH1ku+8UQlPw=
X-Gm-Gg: AZFdTZdUgr+oXs7V7VbadCPd3yJVgbFLLAtASLJo27BrzXt70lasYNrAwGMQIkKnkzv
	Iwozi9lXbFnb94a0Ym7v+Ps9HC5WNMRlhk3Dh6MRVz4B+4il5A5mw4p/CsDP72o9HYr9WFl560S
	DjyvijFXcbCuNVJQ6LOhO6uF6O3YZlumX2TD4pYqBpxkcv5+0jmidg3PioGmMCR9ZaqlaPI5RHf
	kT0t5ozj1zNqIlqG/eA/9CxPiw9UbHEW792DvmOkxcOCPeprxEaHcmXhstLNgWphstbLjHUv82q
	UB6pRy+4VhhI7sAZG3i4yDVYKuU1X/r5zoe6ea8WR/y/APsHr3/GKUAPaee+qYITBu69IgPcN5v
	vjtuLul0X4R2dR7JkWhpsIoKLHqvf/AAke5Hd5cpwmCTQOqMkeFX5BV50enok/nW3f37eu6peBp
	0qYe7GsFT6zrCMWEpIiy/Gh6K93tXSUXCRBqVQWZb/dRJchmPNUHtz391mWVhRqQ5AQslk0ESDD
	neZt8wMHtv55rDlFl+/yxYj2e/muyA0oTy12ZMZwzPSFh3cL+XrIHJ4MgY6q9etrCDRgJDWzYrl
	ZmYfN5HGPufYSUYNtS9+o8c01Ni/wGIoncIHgmCdNjK/Mf/zOMlapvXCNYGoJDcVFjtkI32gkUw
	8pcTeLVOEEEcPcWVUXQ==
X-Received: by 2002:a05:690c:1e:b0:8b3:be52:9836 with SMTP id 00721157ae682-8b7d8a0b081mr19431207b3.54.1797576107195;
        Thu, 17 Dec 2026 22:41:47 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433958sm49789557b3.11.2026.12.17.22.41.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:46 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 4/4] mm/damon: add KUnit tests for report rejection and queue behavior
Date: Thu, 17 Dec 2026 22:41:44 -0800
Message-ID: <20261218064144.52697-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218023731.183145-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-5-ravis.opensrc@gmail.com> <20261218023731.183145-1-sj@kernel.org>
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

Thank you for the review. As mentioned in my replies to patches 1
and 2, I will drop those patches, and trim the nr_dropped and
range-rejection KUnit tests accordingly, keeping the
queue-behavior tests including the held-lock -EBUSY check. I will
also take better care with the indentation and use plain tab
indentation in v2.

Ravi
