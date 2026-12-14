Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230278;
	b=cG1meELdgDerucZsfA42AAsb4v06vD9ykI/PZjKWH/O/3vmKdS9NAiYBukuSf2udIe6k
	 SkMNQx9NLysqJT2O5thGk+IRQ5eOkNapbZDnep8VG40vq5ujPd1FMhLU5LGnTC4khWL78
	 19Q2fccrzb4RIj9xliOKczy0qla+vAFaGaOwAE51kfe6p53f2iSRTOpqC578ue2CgeXTM
	 rKFml5zT0LlYDnPt5IzJIBN8JSeXMzy++IXxMtLfNsDqVmYWtpKTsYadrLOurkmxIOp1z
	 xEclmj7RKwrXKRz659eRXf0CvfFDQBINoUubfhADjwkCSwsPUIdHQz5v/OPRjXNSm/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230278;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=IZQG2gNrG0iPviaQog7SFiapdWI0MVVZiID+HNN0XxU=;
	b=DbufLLtnPvHsCqz5+w+RXz8pmRISwDt4hmrgPAbINIRH+hmJZEOBjmqeNA5EBT1aFnXo
	 GWOkzo7giAsURKEQBTU4iZZDkFXVpWbSHP0mXXMjf4CbsAy0oD4pmgfllAq2xiudl6h9V
	 DfsVBl7/dgKbOUZ3K0ZoPh5/t+KVtvBMOJWMedtvOCF+VViGMzNPBDMq3yGzg/PdKETFb
	 W67+SQ4ebCKI+4jKd0+vATOlKeSK+al2fRNjH99NzP9pG/xkk8jtW+zQ43t1o9ewlQDdw
	 jQgZCONcoCGzyxeZt+GLPyMU038nBZRz59lwUeS4J13UTd3Fu5Y8lj4CSvylZSpim1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=c0eZywAK;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D22606A31D;
	Mon, 14 Dec 2026 06:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=c0eZywAK
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=IZQG2gNrG0iPviaQog7SFiapdWI0MVVZiID+HNN0XxU=;
	b=c0eZywAKoH6RRoyCS2ExlFSI06twxPkGFN8PNjHY0GlWNidEGqDA5LUYRdQbYribsuF1aN3xn
	1ttwTYtZihyIGFWJCIGNYJ7I+S7HJ92s6EAyGfQ14MDl+N/oRFVSBeRPOCNte4Y1aMRmJ3H/HkC
	1FHQuUL9A9vqe1H0NxhukF8=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jnr6k1yZLz1K9Cb;
	Mon, 14 Dec 2026 14:36:14 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 45FEA40586;
	Mon, 14 Dec 2026 14:37:45 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 14:37:44 +0800
Message-ID: <7020550c-a2e3-4308-8758-faf578937aa4@huawei.com>
Date: Mon, 14 Dec 2026 14:37:43 +0800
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
Subject: Re: [PATCH v2 2/2] selftests/liveupdate: add seal-after-preserve
 kexec test
To: Mike Rapoport <rppt@kernel.org>
CC: <pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <shuah@kernel.org>,
	<akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-3-longwei27@huawei.com>
 <179716038182.3624414.15183538167807587048.b4-review@b4>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <179716038182.3624414.15183538167807587048.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)

Hi Mike,

Thanks for the review.

=E5=9C=A8 2026/12/13 19:13, Mike Rapoport =E5=86=99=E9=81=93:
> Hi,
>=20
>> Add luo_seal_after_preserve, a kexec test that preserves an unsealed
>> memfd, adds F_SEAL_GROW *after* the preserve (which used to be silentl=
y
>> lost across the handover), and verifies after the kexec reboot that
>> both the data and the seal survived.
>>
>> The test creates its own memfd instead of using the
>> create_and_preserve_memfd() helper because the helper creates the memf=
d
>> without MFD_ALLOW_SEALING, which makes it unsealable forever.  It is
>> registered in TEST_GEN_PROGS_EXTENDED and TEST_NAMES so it runs in the=

>> vmtest CI.
>>
>> Signed-off-by: Long Wei <longwei27@huawei.com>
>> ---
>>  tools/testing/selftests/liveupdate/Makefile   |   1 +
>>  .../liveupdate/luo_seal_after_preserve.c      | 170 +++++++++++++++++=
+
>>  .../selftests/liveupdate/run-vmtests.sh       |   1 +
>>  3 files changed, 172 insertions(+)
>>  create mode 100644 tools/testing/selftests/liveupdate/luo_seal_after_=
preserve.c
>>
>> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testi=
ng/selftests/liveupdate/Makefile
>> index 634211c666521..03bb09bb98674 100644
>> --- a/tools/testing/selftests/liveupdate/Makefile
>> +++ b/tools/testing/selftests/liveupdate/Makefile
>> @@ -6,6 +6,7 @@ TEST_GEN_PROGS_EXTENDED +=3D luo_kexec_simple
>>  TEST_GEN_PROGS_EXTENDED +=3D luo_multi_session
>>  TEST_GEN_PROGS_EXTENDED +=3D luo_stress_sessions
>>  TEST_GEN_PROGS_EXTENDED +=3D luo_stress_files
>> +TEST_GEN_PROGS_EXTENDED +=3D luo_seal_after_preserve
>> =20
>>  TEST_FILES +=3D do_kexec.sh
>> =20
>> diff --git a/tools/testing/selftests/liveupdate/luo_seal_after_preserv=
e.c b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>> new file mode 100644
>> index 0000000000000..19239a55ca371
>> --- /dev/null
>> +++ b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
>> @@ -0,0 +1,170 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +
>> +/*
>> + * Copyright (c) 2026, Huawei.
>> + * Long Wei <longwei27@huawei.com>
>> + *
>> + * A selftest to validate that a seal added to a memfd with F_ADD_SEA=
LS
>> + * after the memfd is preserved is transferred across a kexec reboot.=

>> + *
>> + * Note: the create_and_preserve_memfd() helper cannot be used here b=
ecause
>> + * it creates the memfd without MFD_ALLOW_SEALING, which makes the me=
mfd
>> + * unsealable forever.
>> + */
>> +
>> +#include <errno.h>
>> +#include <fcntl.h>
>> +#include <stdio.h>
>> +#include <string.h>
>> +#include <sys/mman.h>
>> +#include <sys/syscall.h>
>> +#include <unistd.h>
>> +
>> +#include <libliveupdate.h>
>> +
>> +#ifndef F_ADD_SEALS
>> +#define F_ADD_SEALS 1033
>> +#endif
>> +#ifndef F_GET_SEALS
>> +#define F_GET_SEALS 1034
>> +#endif
>> +#ifndef F_SEAL_GROW
>> +#define F_SEAL_GROW 0x0004
>> +#endif
>> +#ifndef MFD_ALLOW_SEALING
>> +#define MFD_ALLOW_SEALING 0x0002U
>> +#endif
>> +
>> +/*
>> + * 32-bit architectures using the generic syscall table only have
>> + * __NR_fcntl64; 64-bit ones only have __NR_fcntl.
>> + */
>> +#ifdef __NR_fcntl64
>> +#define LUO_FCNTL_NR __NR_fcntl64
>> +#else
>> +#define LUO_FCNTL_NR __NR_fcntl
>> +#endif
>=20
> None of these fallbacks are needed. lib.mk builds selftests with
> -D_GNU_SOURCE, so <fcntl.h> already provides fcntl(), F_ADD_SEALS,
> F_GET_SEALS and F_SEAL_GROW, and <sys/mman.h> provides
> MFD_ALLOW_SEALING. Other selftests, such as drivers/dma-buf/udmabuf.c,
> just call fcntl(memfd, F_ADD_SEALS, ...).
>=20
> Please use the libc fcntl() wrapper and drop the #ifndef block and
> LUO_FCNTL_NR together with <sys/syscall.h>. libc already picks fcntl or=

> fcntl64 as needed on 32-bit architectures, so the problem that v2 fixed=

> goes away too.
>=20

Agreed. I'll drop the #ifndef block, LUO_FCNTL_NR and <sys/syscall.h>, an=
d
switch to the libc fcntl() wrapper.

Note that Pasha suggested testing this via a non-kexec case in
liveupdate.c instead of a new kexec selftest, since the restriction would=

reject F_ADD_SEALS while preserved rather than preserve the seal across
kexec. If we take that direction, this patch would be replaced rather tha=
n
just simplified. I've replied to Pasha separately to clarify the scope. I=
'll
wait for your and Pasha's input before respinning.

Thanks,
Long Wei

