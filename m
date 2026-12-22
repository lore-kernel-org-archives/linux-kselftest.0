Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901937;
	b=MuYuMFsST65fyaqy3sweyJe64LIopBMpNuPZB2TVXC8BGL8d15Kc+YySLLep7gEyftaZ
	 sg2KQYyhD+1mBWzqdO9ahZVcN/WHfas6Vp1Br+2Hu8wQj5PH7PWdg7/hG15+HCUKjlk0r
	 W91nXCAaMA1l5YtYo2G+pNOm9aVDseonVKmLFaR54Rysvpk0eVzproql4T3FDVHNmuvwb
	 GaHpRyQYKXQGf0VvbxJYjvvJw8yOjuGFipIByRjRQRcxKMPX8BUqVn2fE8bm8g7H4xJHU
	 Udb02nnHaYyaIheosFb1aVz0m3+5XFX93TcvOHe5pBIRXi89hFSxU3YC8LqLqubDlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901937;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=qm0YxZ4+QPNjqobOuIAOY9e3PKBSe3baRy/FKvD3sNo=;
	b=CBLKEhnfY5JcNepY8wRJGjjBUvTEPFwo2PZZ3nKX4Ig71AHwk71ae4g8cR8qR6HqgpAx
	 o8aJdjFdeOcf0eR9Gj6NwAVDx4Xi9iJOlpvmeUwWd2mNVObdxR/7GLb0c1ayi4iG0K4V2
	 Kn7KpSSml10FNXlSzANPU0JAmnHXg7gDBAS67j0iueA9Bq9rRB6RumGtZrzxnUv9WdZ6Y
	 ARQhaqw5nt9Vx5D6ctluQbU/CAmuYd7VTHS00+Oh9yc6Ary5MNXSlvhWMDUpASV79krFc
	 nXpxCT0MY631SSmxVQk4rsz2SHz75l2nS0VRob5c5w86NX1HZNSzzO/kO1JjGBgWgKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wuxFkV97;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956D7606A31A;
	Tue, 22 Dec 2026 01:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wuxFkV97
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qm0YxZ4+QPNjqobOuIAOY9e3PKBSe3baRy/FKvD3sNo=;
	b=wuxFkV97iYZ0rESaEcojUJSJSVLSRpEQ9N2SydZAau/A5MdTnGBC83ZMOgxwmdMuTcNqFeul9
	eXPqJTcTiW4msQNSCqn6sYtAQuEUwQIvZPkLQW9Hiz50GhQBCOrvQzOHpls0pJw4RLOhas17t1O
	jB4RZ71637lKqOiWzqZAFg8=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jtcW363p6zpStF;
	Tue, 22 Dec 2026 09:10:23 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id ADBAA4058C;
	Tue, 22 Dec 2026 09:12:13 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:12:12 +0800
Message-ID: <987600b2-e8c4-4a8f-b397-5659b04faa96@huawei.com>
Date: Tue, 22 Dec 2026 09:12:12 +0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] selftests/liveupdate: verify seals cannot be added
 while preserved
To: Pasha Tatashin <tatashin@kernel.org>
CC: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-3-longwei27@huawei.com>
 <179788987842.2593083.8933576121192547386.b4-review@b4>
From: Long Wei <longwei27@huawei.com>
In-Reply-To: <179788987842.2593083.8933576121192547386.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)



=E5=9C=A8 2026/12/22 5:51, Pasha Tatashin =E5=86=99=E9=81=93:
>> Add a non-kexec case to liveupdate.c.  While a memfd is preserved,
>=20
> Drop the first sentence, it isn't needed in the commit message.
>=20
>> adding a new seal must fail with -EBUSY; re-adding a seal it
>> already has must succeed as a no-op; adding any seal to a memfd
>> that already has F_SEAL_SEAL must fail with -EPERM, which takes
>> precedence over the frozen state.  Sealing must work again after
>> the session is closed and the memfd unpreserved.
>>
>> The test creates its own memfd with MFD_ALLOW_SEALING instead of
>> using the create_and_preserve_memfd() helper, which creates the
>> memfd without it and thus unsealable.
>=20
> Otherwise:
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
>=20

Thanks for the review. I'll drop the first sentence as suggested and add
your Reviewed-by tag in v5.

Thanks,
Long Wei
