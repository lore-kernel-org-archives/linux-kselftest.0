Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230248;
	b=Qyc3y+SzjRAqTZ8dkdXDbHfHOVDNZcxHQjNsbUSaZnUkqKVv40zAbVVZS4mMfGCU0x9s
	 1wKAuFLEKmPwXZ/nd+i0lu3KRu0N0/8mUDpZEr0lhbC2VH3vep3tJlet96/XO5L4m/Ct4
	 pcJVDUmTo6DIXeTNiKi771gs8A4+D0UA5oNtBh99gMb7yLPixL2uxlvriVQ2mM2h9wPYb
	 Yss0clnJVELGBpYoX4TKpNNMxEDGSe02Xbjpau+yV6knIlcX3pvjxAzjBUsjL/QXdhB7n
	 Prc7v8j/LzI22Sk7ZEzUj1CIYBn3aWQV4IlY5dXuZmH4c0KpcNA8G5DnrSF/F0n9Asw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230248;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=R6Xt1A4+J9udHwPTlvFGFAhshNi2a9jVm1ziZGDX/CU=;
	b=e0TVAEISGo2betfNkSQSZNbcg3pdYeZ9STMAWwVNpANVrUjluGgVBlc27BuOE+wXKTj+
	 rV2P5y3y+rq5WrZaBAaaxDDEKMKe4w1GWsPocQHNGBYHPzAeNlD1lrVdMQinfhzV4z1lM
	 pI5g12RVR0wEiR3vLRbZcMPH5WQHqKg2hgu0fo89yaGSIi5FfA8ibiO1USnXcchdP/dAS
	 R9xmUR9373PMlC2QTQK6xpKWRmkEn/HoO8pw8yo/Dk7CFhpxLbScgQYoBxRGgl2eygta+
	 LcRp8s/PuBdaEGLUzASlc0TdIboARgJ26IyPiY2fnqIe/uGYxFPUCIFgRVpTOR+CqZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="4pZ32J/q";
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0379B606A31D;
	Mon, 14 Dec 2026 06:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0379B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4pZ32J/q
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=R6Xt1A4+J9udHwPTlvFGFAhshNi2a9jVm1ziZGDX/CU=;
	b=4pZ32J/qa34UHOn6Uos/ianjQhSn+SYd7wvnis35sm2/NgMYeOHkp7opqdCgRrvDyRgNqd3+i
	6urMLN0nHhULOs2sy/it+Rl3UpoPgWDMiOq17ar67R/spoLtI5JLqhSWxh4nvW9LpO+oU3Wti1K
	OpJR1gyGIojrVE+TefFU67Q=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jnr6441whzpTKJ;
	Mon, 14 Dec 2026 14:35:40 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 8A8974056E;
	Mon, 14 Dec 2026 14:37:16 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 14:37:15 +0800
Message-ID: <6e2e475d-6e95-4baf-a531-5b76d8e992b7@huawei.com>
Date: Mon, 14 Dec 2026 14:37:14 +0800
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
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
To: Pasha Tatashin <tatashin@kernel.org>
CC: <rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>,
	<shuah@kernel.org>, <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <179721961025.2127881.7900370718141885444.b4-review@b4>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <179721961025.2127881.7900370718141885444.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)

Hi Pasha,

Thanks for the suggestion. I agree with the general direction: consistent=
ly restricting what can be done to a preserved memfd would remove this cl=
ass of corner cases altogether, instead of chasing each of them individua=
lly.

Looking at the current tree, much of this is already in place: SHMEM_F_MA=
PPING_FROZEN (set at preserve, cleared at unpreserve or, across kexec, at=
 finish) already makes ftruncate, fallocate and writes past EOF fail with=
 -EPERM while a memfd is preserved. So the remaining gaps are seals added=
 after preserve, and in-range writes / writable mappings.

Before I start on an implementation, a few points to confirm:

Should in-range writes and writable mappings also be blocked while preser=
ved, or stay allowed? The folios are already captured at preserve, so lat=
er in-range writes would be carried over naturally; I want to know whethe=
r the intended invariant covers content as well, or only properties like =
size and seals.

Should F_ADD_SEALS on a preserved memfd return -EPERM for all seals? Note=
 that adding F_SEAL_WRITE already fails today with -EBUSY because preserv=
e holds references on the folios; if the frozen check comes first, that e=
rrno becomes -EPERM. I'd lean toward -EPERM for consistency with the othe=
r frozen-path failures, unless you prefer otherwise.

Since the restriction rides on the same frozen flag, it would also apply =
after retrieve() until finish(), like the existing restrictions. I assume=
 that interval is intended for seals too, and will make the selftest cove=
r it; please confirm.

For implementation I would put the check in memfd_add_seals() itself, key=
ed on the shmem frozen flag (generic shmem state, so no LUO internals lea=
k into mm/memfd.c). Any preference against that?

Once the scope is clear, I'll replace the freeze-time re-sampling patch w=
ith one that rejects these operations while preserved, and convert the se=
lftest to a non-kexec case in liveupdate.c as you suggested.

I've also replied to Mike's review of the current patches separately and =
mentioned this direction.

Thanks,
Long Wei

=E5=9C=A8 2026/12/14 11:40, Pasha Tatashin =E5=86=99=E9=81=93:
>> A seal added to a memfd after the memfd was preserved with a liveupdat=
e
>> session is accepted without any error, but the seal is silently gone o=
nce
>> the kexec handover is over: the retrieved memfd no longer has it.
>=20
> Thanks for catching this!
>=20
> I think the right approach is that once a memfd is preserved, we should=
=20
> not allow altering most of its properties or performing most file=20
> operations, such as resizing and punching holes; adding seals should be=
=20
> disallowed as well.
>=20
> There are many corner cases that become much easier if we consistently =

> limit what can be done while a file is preserved (from=20
> LIVEUPDATE_SESSION_PRESERVE_FD until FINISH after kexec or cancel on=20
> unpreserve).
>=20
> That also means the test doesn't need a new kexec selftest binary, we=20
> can add a non-kexec test case in liveupdate.c verifying that F_ADD_SEAL=
S=20
> returns -EPERM while preserved and succeeds again after unpreserve.
>=20

