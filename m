Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901584;
	b=FpMPjK0uWrB8Pzlc4rUcv707qlwL5dfJVnwAZJ2VXrovwhspxNsTp77Fm7AkmSj5gAeo
	 a1VE7k0xp4puuKHoQxDQ7wedItdj9O3NMLOjSXOWlCiYq0gIYiDYzoOkH7E6Rlk1q29M+
	 Va/KsPccAjnHc4fbDXLCrGkDneJ4iTbnoj0TWoTClfrCUwj8hHPQaOLe5CnAAOEEa5y8x
	 RdKvUGIUhX8QBdkjoOXirfbaiozGx9IXzutrH7uDOC1iOtEPqQ7MkXP46L16nxPnipKnW
	 gSPQgR8bH4C2Sjn4ZPC/keOUue1QTSmOMLSaark6V5KQ2p0adyct25aKILJBjdz6jUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901584;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=e+CMt4oUGd+InbAKkHwkOdAtABSDxJCs6c9bgW4TMr8=;
	b=g7zI8LKXr+fMeOq7phQLdCwoCzlTPXmIxvOrCggZ2NLfGsbybVJlXJd11rs50pDZ9D2n
	 UMFgMSH+4SFWvJ5H0EGfttlDBeWiZbjQ5BHTP+ie07XgJNsqMCGrsM8pl4NgVd9q7BiQ6
	 5JWUoqzQuULcbmdEG2wCkoEHjENY6z/woyPyLbmrLc0+Gw3MgnnmYofGpD+nYAZ3xdEtV
	 t1j+rWr/oN0MNjiPLTav7YsuUjC5uHnhyYP3RQDLjJCpB4uO9iCFhoaOZk4r11Cml8Htu
	 DJNTOiitsaui2S+JJQa/8bxNUR88CSrJh2L9d5goFarHAe/JwsEGYqa4znp0cNyhY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JCLgCJVt;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678DA606A31A;
	Tue, 22 Dec 2026 01:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JCLgCJVt
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=e+CMt4oUGd+InbAKkHwkOdAtABSDxJCs6c9bgW4TMr8=;
	b=JCLgCJVtr1d6qrVqlQjSwoy+b+le7kwh4JRGWq1h5zNWt8254JtC37X+mi5GzMx58Hf0irJjm
	MZnT5nW03VqzRiJZDgx1nFgp2qzbPKHM+B8XpRt6rCqZ1kwPW5HnK1I5kl2HCcLgDf+9SVYivaQ
	pIhEGuDxpvrCPfhaAFld1FE=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jtcNT6nJ2znTY3;
	Tue, 22 Dec 2026 09:04:41 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 6AC9440590;
	Tue, 22 Dec 2026 09:06:18 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:06:17 +0800
Message-ID: <8d432e38-794f-41a9-92a1-b1342bab50fc@huawei.com>
Date: Tue, 22 Dec 2026 09:06:16 +0800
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
Subject: Re: [PATCH v4 1/2] mm/memfd: reject seal additions while the mapping
 is frozen
To: Pasha Tatashin <tatashin@kernel.org>
CC: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-2-longwei27@huawei.com>
 <179788987842.2593083.361421434837052867.b4-review@b4>
From: Long Wei <longwei27@huawei.com>
In-Reply-To: <179788987842.2593083.361421434837052867.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)

Thanks for the review. I'll use the shortened commit message as suggested=

and add your Reviewed-by tag in v5.

Thanks,
Long Wei

=E5=9C=A8 2026/12/22 5:51, Pasha Tatashin =E5=86=99=E9=81=93:
>> A seal added to a memfd after the memfd was preserved with a
>> liveupdate session is accepted without any error, but the seal is
>> silently gone once the kexec handover is over: the retrieved memfd
>> no longer has it.
>>
>> memfd_luo_preserve() snapshots the file seals into the serialized
>> state, but userspace may keep operating on the memfd until the
>> handover, so the preserve-time snapshot can diverge from the file:
>> seals can be added at any point in the window between preserve()
>> and kexec.  Operations that SHMEM_F_MAPPING_FROZEN already rejects
>> (ftruncate, fallocate, writes past the end of the file) cannot
>> diverge from the snapshot in the first place; the seal set is the
>> one preserved property with a change path still open.
>>
>> Reject the change at the source instead of resampling the seals at
>> freeze time: memfd_add_seals() now fails with -EBUSY whenever the
>> shmem mapping is frozen, i.e. from preserve() until unpreserve(),
>> and after retrieve() until finish().  -EBUSY rather than -EPERM,
>> because the condition is temporary: it goes away once the live
>> update is cancelled or completes, or the session is finished.  The
>> permanent F_SEAL_SEAL rejection comes first, so adding seals to a
>> memfd that already has F_SEAL_SEAL keeps failing with -EPERM while
>> it is preserved.  Seals that are already present stay addable as a
>> no-op: the call only fails when it would add new seal bits,
>> consistent with memfd_add_seals()'s existing idempotency and with
>> shmem_setattr(), which also allows the same-size no-op truncate
>> while the mapping is frozen.
>>
>> In-range content writes are unaffected: the folios are preserved
>> in place, so writes to them still carry over naturally.
>=20
> The commit message is too verbose, I would reduce it down to:
>=20
> memfd_luo_preserve() snapshots file seals at preserve time, so a seal=20
> added afterward is silently lost across kexec. Unlike ftruncate(),=20
> fallocate(), and writes past EOF (already blocked by=20
> SHMEM_F_MAPPING_FROZEN), adding seals is not yet rejected.
>=20
> Add shmem_is_mapping_frozen() and return -EBUSY from memfd_add_seals() =

> when adding new seal bits to a frozen shmem mapping (between preserve=20
> and unpreserve, and between retrieve and finish).
>=20
> otherwise:
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
>=20

