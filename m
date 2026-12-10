Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920627;
	b=0DDVjVIUwHMr/dVdybnSApg0yA+A8VM76VtW7Unxi6aMHHXm4xbPBM00+yj0qVob4KcF
	 2tHbW7rgqFEiKlR4Y7FX9TfLO1F6JCt/OixfrhAXKZ73mtI17/3PgOGco8BKV0w+L2t73
	 s6BCPiiE7+GmuE8wrsaeR5Bun6mbEVBAVjZgtKxjYO6XFoyb5O7y3OkahgN5aKC0HwBY+
	 sxyDeBn2zY9ZL7jMZomljTZGP0D6pPiZ4Np64m5DTdVkARdbt1hrdXaZv0k/VXemEuWXX
	 XqHrNJILWgwig1Aee3yTAx7MbybeWLozm65hD8LX2ta/vkGajN3QH5Pj+DE9UueXU+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
	b=eX8uiyuULMflAfSbHpKzmD9EdzJJ3yjXmOuzfucjw5x87BYZOO7PwWVa9ivgAmkdTTZ1
	 bxzDZjM3/5PrYooNQSlAIazcvJcVyAvn2WK2WHVcyq8odUCcDauIeAbRFlbtjDyxv8Ev9
	 XKsrCHEBWWJxDuyiY5cU3y+AtpCzQMHTNG4nVfpAho0x+R9JbifJNqlSFMuXzCvRmBtQ2
	 2+S+tLEiAjjWSJKmGRE/1qIDKnqLQdiIcr9N0dLpYOwyVuCV+XceI3fEAEWBuN3V7iz9s
	 VylGF8lbt+uO9lw5x2MWtNhZSrBowHReW/cxrXiN7KpvOu44NXMC8KT35w+nUmTnUkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OPm97uyg;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3ECB606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 16:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3ECB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OPm97uyg
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce1897021easo52319a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 08:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796920626; x=1797525426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
        b=OPm97uygB08C9VicNIKp6tBeTtGzgaNpxzLJHb+drpPDXLxVGtT7K4WB9A2u1nSuVY
         hiQQSuRFrb4EjWPqM2AnzbMo9fMZ5DkKCkWjtjN2hTaQsy/OfR7jTueuxHN5cSMNyeUN
         t3zbzCOTSprr5tMCrbNTRDrQfAXw7+5PUclO54g1OqXtht8PME3EDwPjL8/cCVlVbW2b
         1PAMtlPuTdXkICagEsD9waHtW78FC9axTnrMTE/8yklFqdVwTPv70y/LV0h2ahQ430K9
         SHOSYYyPdo6ytm7X+SSAB/MU3wosvVaZBCmjHJez1gxx6dM1FurUTKROtSdsQ2ARgPn1
         k71Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920626; x=1797525426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBSVb3V1csROzakj7FWkpl4USxoZcqsJ1nvmhD6uHRk=;
        b=c57hkhuzgxrxHeT8Mc7XBKQb+C35ivLOmgviqS6Ta2LZkCaLiX9rpxA7xHwTlp+TBE
         7YTSICac5rgtDmGbg3PkNqfqCVCD+gI8x9FtSfZvO/TGjoMgirWtJx9n63noVHeV97oy
         AcB8Yc9jq0MWBqh/5+ZACTkCR3OavOAZJAzo5StVvBdE23Sa63b2IKSZHMRq8TRRkYLU
         nw5sUeUSwmr/HTr5ztOyquPEfaxCkqIV1XLyzYWs0aBDwMJUBgEs513QtYU2B9gBR2k7
         Fe1H1VoAIiZavJ7LgbSCrB0gljU9Yq7mzO+TzFQB7xmAAjvIkqUHI5Mmi5/q+AAmRLdd
         Yi/g==
X-Forwarded-Encrypted: i=1; AL+hErEDHEN1nioaCtMYflmbPxZmDf/t9UBRnI0Cljt4ARqdh4gGIXB7PmyvxZ1UKsY3hBfl7EmjRFjuR31zBe6P1EU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqXYx/ZU9o3wI6m8SM0Lrcx5Edmc4YJRISBvdE1Gx+iTNyxnBO
	KGZ3vkm6F1+uHvhfgybWsc4jiBrSNuAHHmTkki8IWzhB2uXEZA22fweInnZpvr55tQhO7QodcYK
	vrlrK5I6OiQOnhmbXwsfvQEfnVLGz5W6jBKfY
X-Gm-Gg: AZFdTZdqMO5vzuiSiD0zmMuvSYjZpBOI24+pokvuiYnwAJwfGLK16vX6ya6SnXl8t3u
	X++vLDlIoTUarwTbty+Z2b52cEatUubafWnJCW3WRkzoT/r1IMY80eY+zpkX6gPvq8AIee6GkHq
	AqaIAr93lwIE+08q7qlBULah6EqJehqCx+qi5JM5HwL7XTlRoVcbxwmZZKKVNH/JKDvZDS1NWut
	G8szRFz5ELogoNpHJwXBseYHXzliDpuWhRHXEulZnnjXZ8rroNhq9xQW2Me97ptAcPrp/KzGFq7
	Csip2okPYjXdT7zOQo9H6j2BNV8UAxqcDz1V7TMQTKDDFFM30/LYXyY7tBCetecAUxJD5Fp5Uj9
	e6gedWNfrSKSFmSLvkbJRvMKWOPmkt+HDst45mh0=
X-Received: by 2002:a17:90b:3c8d:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b86f102427mr6716092a91.8.1796920626078;
        Thu, 10 Dec 2026 08:37:06 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f9465d8sm911425a91.5.2026.12.10.08.37.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:37:06 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 2D6FE3401AC;
	Thu, 10 Dec 2026 08:36:35 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	idosch@nvidia.com,
	willemb@google.com,
	bharat@chelsio.com,
	dsahern@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] Spread rdma_cm connections across ECMP paths
Date: Thu, 10 Dec 2026 16:36:35 +0000
Message-ID: <20261210163635.106131-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203234720.2428689-1-tmenninger@everpuredata.com>
References: <20261203234720.2428689-1-tmenninger@everpuredata.com>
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

v3 is posted with only the RDMA patch, for rdma-next. The IPv6 source
address fix and its selftest are dropped, since Ido will fix that in
net-next.

https://lore.kernel.org/all/20261210134729.4294-1-tmenninger@everpuredata.com/

Thanks,
Tim
