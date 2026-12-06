Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590881;
	b=UmSUxT7dJcRfJDto/o+aJg/pe+icHnF6bxA0PaSyCCpD/PZMeMulIGrhyeC9eBnGiqYH
	 OgOnbybgpjxRyNmjdvb9O0M3Lrw/KuaTFt17gawk7k0yiqrix2WXWcYpP2aIhbWzdnH30
	 KbGgOcC8X+VydlhqdSwFEZJXa2x+n2Jkux5gg9ARd7/gO+IJLQO+KaLAt7qLMgqd+zNhR
	 s9Sp04pmVZx1N24NouhyqIoGExUPLG93/upPC6X3vlCcxkTvawrRRbrMTDKi53z33aKgz
	 xkShNlsfnR26Ll8rws4qdyGKGCkg0cVVykkMpywT1o3NamZ7eKajN5ByE4ooCARgbrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
	b=p5MgTzJFYnXGmJS5fSQlSRsrOjS4Uge2hzrGswZDtqgFCH9hfkdoQmhputruDHocWaVh
	 aao8OLuX933JfKtbZTb5eQnvVmu2+uWVFvpgqeJsYZcwRqjahNfRscZR8yaarHJK+6Xbb
	 keydYBxYMPJYP0s1gM5uJvQ95UxQSl00uu6YpunAUmyzMFfl3xRUXdpTD39oLzeBFW3hd
	 1H4BZ6vNDpfz0GMRfELcTP3a4HyPuNt27K8li33ODao/LI7TR0cBg4M9gvefhevTiL6fg
	 rVF/os7xPDfgDBfcajsWMoqrJa6uAaj/huVn6cDVW/Z7NZ40RkTv13CaeIjonWxSgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=wzXzDwFB;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BF1606A31F
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 21:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2BF1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=wzXzDwFB
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1400914a91.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 13:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590880; x=1797195680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
        b=wzXzDwFBs2QyWfssiQrdEJHcIbJaUeHUF6UtYp9nFcHF/gz0te5pFR+GHBuR2pSgyz
         5uSr0EkV0CdRDbZRuKPwaZZjN93jKo8YOHB4qV+ydhED2MsTQnEEoJptPdPsUi7FYiQx
         RFswcXjQJ1nQKbe8GAttYozLmDie4SZVCcyOIRImj3mFr6JR5AM3Yyr9ORnX9UauJGk2
         ZcI4ezqGBoii2sy8BDEiSp5YYSUfaQc0Iizjvd3rJRiYZk6dEc/FQdQS2jZh4ornlXa0
         HGYACswEyp796YtnKUtlkdeBL5EE5CiC9gkUCh1VP9vDJBuW6NPh95ynTH3Apg2GpoPo
         ZWQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590880; x=1797195680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
        b=quY2dRJ8BIsRIkL2r0QsJ7AeRCC/th/E9nDZDVcIGy50bB1DHjEZ12EPEOL4COhpOP
         RQaLTNjKpQ+2G20wT56Ai0tRmTnK4xFdM4flivjBvKwqFIg5hcCrhr8NNDveZ3yptpvV
         d4eaZmo71kFc7/5imD4h1IPpCSMWKiG8My2NZUaLYDmMeq5vd48B7AfXRib0GMF21WN3
         v/HuKuYuAswvFsO0sGDw1Pb7y/PhYD6/hcFj3RDLVh8ODWuDpbQMxA00KC0r1onIPGgD
         qg8Q+G3VuUj6zwamg0pd8X+39AC7tJZe7gg8PW7WsCueStEXRST4CYtpTNMtyshoY9kj
         fi3Q==
X-Forwarded-Encrypted: i=1; AL+hErFLe/0X1FRsdXzM0IoReG1c8oepJMBRJuBe+fBnM50VWMFGzKxpINrEWYWTCsN1e/KR6mJ+2gpSXET9L9hIxjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGePe/vxI6ya+tIgLiri1wQuEZRmjtcvGyfJ+rVc3IXFF6IKn2Y
	UWp91MJO8MfP9/OAzC/liTInn2bGol37P4+Kf1eK877zISr/JyWwnoNfxUfYn5YAJteDZ01fh5n
	0QnpbGq1js8L4Airm+WUHNXTP7N7dtxWcWfrr
X-Gm-Gg: AZFdTZer8DHcwgfayj68bBI0522YD3P+tDFDj5J+Y+EFtK1JrQCL4wxLKWpOSvNXXbV
	v8jieoQRre8qHkAaOBtDfUecUBLiJjRjFbIgVwDmxwXjJIAc90fQvE2QMBA4DaAJHZGeYjFXasR
	4qzmQ9hfkqZyB9d6Naci2ni8ZFVzDe4JSjgNW8yfs7Q8aBjaNA2+YTD7zxV1IlegUMgDoD0Rql4
	YqJ7SK6QdN0JtI1wQAHIi6kdsPeBeGC/m38A/hpDxV6r7HnCiZ1Ezt9RL4PhU3wbBHNB++eA9q3
	3dbZeGo/bfeTtDuwoQY9XY1xOMY/eM7xmBwo2eRAcscCCvGARdoRRfdFubcSh93feVTmK6edG8o
	X/BB8uB1rc+gK4la+xnuwbwD0pNM2sP9gSl94si8=
X-Received: by 2002:a17:90b:4a92:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b5e06bd158mr8339121a91.41.1796590880363;
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b61664813dsm2162576a91.2.2026.12.06.13.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 907803401BB;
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
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
Date: Sun,  6 Dec 2026 21:00:48 +0000
Message-ID: <20261206210048.1022567-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643104797.3146.10807230740872201020@kernel.org>
References: <179643104797.3146.10807230740872201020@kernel.org>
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

> Should the new branch skip routes that have RTF_LOCAL or RTF_ANYCAST in
> f6i->fib6_flags?

Yes. Will fix in a v3. Same objection raised by both bots, only responding
here.
