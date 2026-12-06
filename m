Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590881;
	b=01+lrsqN/QmULojUhNCTnyHV4WiDEl3J6ryyeHcb8Abrq65paqAUA+66zK3UMcXkoh2I
	 TtTlTYSFSQmKieDLkVeEua36+MHuadP9WUXahX8XnuE7hHvBa4HI1SIK+fTlImndQnk2y
	 8CdGz1y2yYUmrh0MIodt/fD/MmAiW+gLUOoDG5t9w9YHY3JT2YGsT6HldXihBg5/7MFUC
	 JPRZZtZwbDuM0Hom1+gFTBlk8GY3sXGYvy0q7tUIffjKuDQKC5V6c3KT3qmNAVurAfi1V
	 mKRwFfEtuLw2Vg8ddxdTbP8/kRQvpoc8vrNmZ4ksDD3CHUJ10rPnZKc9UJTfQzMcOnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
	b=TsV5rvwPz538G2tMUg5qEilWuy4RrRlQqAq841RI2gdQTnU7QDkHFgjIi8CDD8p2tNOc
	 2cqdOXRzAvrjVqtzBQt9xkjvfN23Dxx9LD/UyjNN1opL/0+RgL8l3NUC27DPsLbr6SzZY
	 zGq2CVqE7s4fBz84/nrSH4oACVZApthCFMCC57jHj3fBlgIpg23I5y3IPFvPtmUapDxht
	 pR6PT8WaDIvaQC2YT/7mgssc1/LodJSKDhiOIq9v4PWxafSr5+b2Cxca3jN9+rMTGA89f
	 d50H/eSZAfGljFuDIDOb8H2z2zdPNgxYaziwr+6inerDqJvbag0refrl6yGXy5AlkAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uYl3RxcC;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5480C606A326
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 21:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5480C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uYl3RxcC
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1436592a91.2
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 13:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590881; x=1797195681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
        b=uYl3RxcCQXBbyEb1XluWn/QEXFdOlfzhW0SsFnLqUQYAUdatTjD0gnxsy5at4MKwLB
         MA2plLu0JHD87LfakH6U0badOzYgsk6sBx6RIFZaSi1t7I+kgscq95SmOAsnczoOoz6e
         qRvkXIrz39Mq5TdX8aFlCdmNT5Z9kXpKHuomlzhYWDWikaLfLlrhypo/YCR0JnDVqBvT
         U2qm6ZWT28LO7MtZfV87jEJkQdUJfghAVlODRCOLaTXPZIUJQTqkIqH3NWkRTRJ+NxWZ
         MgQ1YI4UYbqclQpQYWJXCj0TLCXxB+EcXYPDnbPHqxcnfxvC4TjfWBbPei23S/wQUx/9
         Tq2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590881; x=1797195681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYil0Xojo487B8VJ7Q1rg92BGOsDSwaMygywphcCino=;
        b=ianDoWyid0sHEcISLpOSas/5tV9giKUYUob4S7oj3661iGaaMGYHUn6dJns/c1+0Z0
         tkwiQyDcC2kdAlcf5bgHF1KqLimFdtyNUvSqIXhdS4NNLta5X1hhr51/ztSvn1Wui2TA
         9MY9GhkM3K7ZXiWUrUrNg4OW4wgn8tU94Yu7kddBxxVncQgTtuHcKJP0pkkPYlFH8u5U
         w4hqxKw34+w6gb3ylHehbrfVbsTIDhJ8dcmW5WJNJu3igApKwABJXoNV3vdT+MCivwti
         RpOmFiRGcoROSIqvqufVBbOEvUa1pWwvcaL3pz4q7MI6NrtuJk9HVcsRXIdFBwh1sb3p
         tsVA==
X-Forwarded-Encrypted: i=1; AL+hErFq+uyTuhc39pU+92mu47+YmAYgdRMP1wRE5wKG4H9Sg+fV2RDXryoKRucUPqdJchfUaAAcbA1gQHRMMctpKiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi9WwyGOTOylP4yMBqvmFK5vAWyVDw+yqmZRYrQjIYdT7U1/aS
	fQTpvTGGtH74mux4JHtHh7uOKohXlluxNJEAFep1Am4BVzMXEtZz0xj59aSfh6U2TtnDl3/spYM
	qI3syZ5oPI284vqe/J8a0MajRQsomwr9lJTC2
X-Gm-Gg: AZFdTZenMudh+WUAInrjPz+NCKcEjA7GilPnbGA5u/sm1b1tB0Oi5NufJbG0rLD2lNJ
	a4ZGS2U3Ehn9KeEZy7VebS29/uUACYAx5LdPpiBnVZwl4IZcYYstXYkmp3DFdR4mCU1UXoKEWFv
	8hUpI4d8llfIcVQ2NYxG6WvTCVfrOCwvQhEtpeZW/WX7YB3SgHJmo9EbKQEpGnYZGfIIsVMUNCz
	gO9e+CBGKr4gFFFRkuGd3EVsLLOax+xcuCVXTI5O3/rhYQH41kW/kVHNDI9KoKZuf7+XWH9O2GQ
	MmGQl8ZEji92+qlgpmDaPivgu5VDB4kOpCTTl71+GYYBonD+VZmnrqyfdTCwRu9FY0pB9Wa8qe/
	cA2hM+7tNmesgclBbU2+71NeIzjlcPiOfUeEb8KM=
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr6984807a91.14.1796590880723;
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c72ff2b4sm8237295a91.0.2026.12.06.13.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id DA9BA3417A7;
	Sun,  6 Dec 2026 13:00:48 -0800 (PST)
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
Subject: Re: [PATCH v2 2/3] selftests: fib_nexthops: Check the IPv6 multipath source address
Date: Sun,  6 Dec 2026 21:00:48 +0000
Message-ID: <20261206210048.1022579-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-250816@kernel.org>
References: <sashiko-outbox-250816@kernel.org>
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

> Setting rc=$ksft_skip and breaking out of the loop so execution reaches
> log_test() would record the skip and still run the remaining subtest.

Will change to breaking with `rc=$ksft_skip` in v3.
