Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590852;
	b=acIZzRITwa4pVDoO5LHTEoauMLobCFomvAgrCWv2ivgji1PlW56qFxRlvy61rnn3KHRi
	 PNhVhOkiQyHDafxvtY0P2865RQckmFSEQX06VwVwAGnPslnET09CdiLnC+TWLanApOsyw
	 lNMlpGwIh5X1tWN8bROAjILCdy7IpgupqGjDf+YQdgfsWDS+NugWw6nWBx83o71K1nmdt
	 dYxgDU/fG0WOFJofontpGQ2md0eDJ/DvmIglaJw5NS0LpUkH59P9VidxYC5ienVS/VIuV
	 PMNBCwCh5mfGSrGx/LIohEaEoayshLr3v8O1h81N+5w8ajE5iCSNwS2Abq+Aj7prcWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
	b=qEeUwTpuA4e36OKnl632jTxcGCOGKnvBvm0N8qV3fE7k8TlKtWN6UK4wBkuTp0lrz3dD
	 fjb8r7cOuOQKoHQhIMx36eYYUh0epHIdypz9ti7iakpwt/g44p0TUWnxQT7ucte6gHryS
	 OyMor7A1G9fRPOiQ9cUQkF8J3hhBACnYPNvk5IX1U9TWzEfkbK5NSwncsWm+lMBDw/mbq
	 AGMzuQt1IGSE+aAr2DW1NF5A6T/qnW/Om8klvzk2W3nvIbz7M0NmFLcMrr/FbD4q8e0g9
	 250DNLrh9nRjaM1KsJ3GTqEH7IpOrC6juV6xE3K0ujvKnJ1cQAbH/PZL88kD1adUMrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=NSMasYQx;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091FB606A33E
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 21:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 091FB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=NSMasYQx
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1680376a91.2
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 13:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590851; x=1797195651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
        b=NSMasYQxzYcS1l2O2uw5KyO+J6jsXJ6z2xm01NLyXZ4wY5gqHuzeS06wQzQvC+mXzd
         40jWUZbbN2YkiOYIdO+6QHmMcAju4OY+xDyfjTbGP66jPsjwl4GxhRZdjEMolWPGneVd
         9fS4Io3WKzxWAxxC1nuiS/TYnc55qEVYIxYpriVfYL2reZx4peASgZNftYGRW2m6wGwh
         2jtypNira7+DF3ChEu1cYGdDtv0eEzCBaHttAruABRYUhDWABHYUHteCXLVFjq0myDS5
         GjJ588RT5/mBZF/JI3/KM8eUev4SsyC5oxZrVRiISQbO98wZIMMRvHRfNvAOqVaf2WOv
         9PIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590851; x=1797195651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
        b=hoDqrwn43QiXUe/s4eJF/zjPd2gVBl939NZTKu9eT+Fjen1Uig/konkMtVHUN7I01Y
         487STpKBp0YSqsfVT4oOjomPAeYXrpjqN/Kg8zAUk3PqCxrWZNuSFSgTjTQGJ9ePVvAE
         LlD2sQbpI1e9DrJ38CznAlwRY5fca3+ifye1G8sn41i6p3Rq3KGyjlX8mj8r2DSQAdL2
         koClqRzDfNqlq/rRrqSeoSqvNSUMPqQm1tnwC/ULAjFbE2lS5v5MiRbV1EkwYmKS1w2c
         hnHAW8p3lI26e/3Cvy+RrB8IgYuoaXJ0JxpgH2VH1Y0A4fPv+WualgdN9U1q8/yyQcCv
         Yxng==
X-Forwarded-Encrypted: i=1; AL+hErEkJ7XAm+4/zCPPeHCrySm1kw3Diaz2ZOT/IM8RzQWBLGecsJN5V1aDuhNWGOFqeXXRGnZyG+/cIoR/b1s8Wgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgIp5QIilXK4mmQtRfWfwcZejEF8KSNwjhmT/LQlLO5zbOcFaz
	rfQTtl+OZcP3467dW63+EbA9BDcAFLKtlG+vV+7eowPQUREjakKTqSKUD8TBY8Q9jp1MuHZff3A
	GVCXFEX29ynNQ4J3e6FRuxfCTRiZ0jCqLXQnW
X-Gm-Gg: AZFdTZfdGr++/xEG1S3K8MRvC+cDU46YO7+gNm6CmvK19oafUmNfFArgpFz6P5YRg9N
	IbFk2eyVvok5nYosS65Wga5vemBR0Idrvd9SNwQ3ZdvUr6pl2hly8wTcxvxMU/0Qvbd9r95+/95
	OumbDBK1QE4zxK7DoKHVehkAli3mf1zrFT28tvoYpRL0jPzl0gqzRtTTqXUqzoyzLQp/GH0FTsr
	s87VKmtiLxnLYSIlXudSQOUn9AYiTgXbcVMP2BUxmERO4RGrrToZOUVBnqnH62gGAOtlfNfKdFL
	E10oSqE/j2iYvgC9hzJlWnI9UoiWhEJEi9ryyCjkjH5Sz4DJWXCEN2LFMU9kefMkWxTHgIejXFq
	86RKGiuSJpyl0nl5BYm4Iv6uEPIHp2UXcacNqnbE=
X-Received: by 2002:a17:90b:3d8d:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b5e06be122mr8355906a91.63.1796590851192;
        Sun, 06 Dec 2026 13:00:51 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b61662cb75sm2169404a91.1.2026.12.06.13.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:00:51 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 780DF341831;
	Sun,  6 Dec 2026 13:00:49 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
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
Subject: Re: [PATCH v2 3/3] RDMA/core: Use the CM source port in IP route lookups
Date: Sun,  6 Dec 2026 21:00:49 +0000
Message-ID: <20261206210049.1022603-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643105116.3146.11951961371618442363@kernel.org>
References: <179643105116.3146.11951961371618442363@kernel.org>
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

> Can this lead the iWARP drivers to resolve the destination MAC of a
> different nexthop than the one rdma_cm picked?

This is the same problem as the Chelsio route lookup discussed on v1,
where the mismatch was measured without this patch. Leon and I agreed to
handle it separately, since none of us can test on that hardware. I've
reported it, covering irdma and qedr as well.

    https://lore.kernel.org/all/20261206205415.1018938-1-tmenninger@everpuredata.com/

v3 will mention the iWARP drivers in the commit message.

pw-bot: cr
