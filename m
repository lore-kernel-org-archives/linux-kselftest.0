Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870718;
	b=ZVtaMJEIc3xp7ri2SxdG3MuP5GUmLs/hzUl8IZYpEhB8JLJqHFx9bSb0NIWEf80Pw3fn
	 +l1feb5IK5iBSe01iPDojqfXRnzdvQuk0OgVEGQ9QVyhc2PyPtEqRP6z/oOr9r4+wN0p/
	 0rtqA/ogMJ/pc+fwOZSI+r8hIqnmFABKvzUwfstl+RSDK4wqCoM2ATQgOdkcyBWve4Ud7
	 ktlYNgrS6ea54s5J7aWK2qZv4G06S2WHsHBtejZ4v7Izgxo48lNcSUIzLP9XCfPKez/wB
	 kmjRblOutKNroDxJxV85WkNe6a7437aV7XbZkXAgezorICRIR1287lEUMEhFO2IFRHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870718;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=WrdHzCFul+8nkqwq6P6ytvuIpfjNDFOsPN5zrLTYKpM=;
	b=gfEfda9mS+hAz7wuydJw+JgtATdw4KY8Z+Ersn++14Dz2XWQux9sucehdSMVuQgC+xxt
	 3fC5UxMKSelmzgiSE1OUUSVWMh5YGERBsC5bAq8Ss/R3TBDKUqdxv626Uj014liwGXril
	 Wpieuow57WF+1ZMJBFgX6/VuYsYTo4vtJrmQL+VcC1EYHwsCXPncMod3gQW1gHuA8fHfn
	 ssRwTuAKB6J0841TUAY/uFd4cEarlT3dweDNVzrKHJ4PlyldivYnsNap3pIHZ9mXpBjkC
	 9kCemaaia0h/PDZrjInXfuz8+gWWd6vPSq3kBK4M3t1EOujPyv3BgFCZzSXtL21+1LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nzly20Xl;
	arc=none smtp.remote-ip=91.218.175.185
Received: from mta0.migadu.com (out-185.mta0.migadu.com [91.218.175.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9D2606A32D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 02:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F9D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nzly20Xl
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WrdHzCFul+8nkqwq6P6ytvuIpfjNDFOsPN5zrLTYKpM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870716; v=1; x=1797475516;
 b=nzly20Xl55p5zjD2Fx1i2nYJ7tbTkUaY2Sk8l33WNTm6LS/+zIwWxzLOYPn8rab3eQvDuhXw
 csRkESBlndioa6g0yM6G04aXMHoPFDLdSD3AOELlPw1C/j+RBRL3Zz1HJ/HuXF5D5cpoR3H/R5V
 AzNR71G/i+YKBdnGZzVrTqWU=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f69b036b15901f32;
	Thu, 10 Dec 2026 02:45:15 +0000
X-Mizu-Trace-ID: f69b036b15901f32
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/4] selftests: cgroup: check the initial memory.current
 read in tcp_client()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210-for-selftests-cgroup-v1-3-b433dc24dcbe@kylinos.cn>
Date: Thu, 10 Dec 2026 10:44:55 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Content-Transfer-Encoding: quoted-printable
Message-Id: <A280CF54-1B80-4947-AC56-43A1A63B9BC0@linux.dev>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
 <20261210-for-selftests-cgroup-v1-3-b433dc24dcbe@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 09:25, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> From: Hongfu Li <lihongfu@kylinos.cn>
>=20
> tcp_client() stores the result of cg_read_long(cgroup,
> "memory.current") in the local variable allocated without checking
> it. cg_read_long() returns -1 on a failed read, and that value is
> then used as the baseline in "current - allocated", which becomes
> current + 1 and shifts the socket accounting comparison by one byte.
>=20
> Bail out with KSFT_FAIL if the baseline could not be read.
>=20
> Fixes: 3360cd30a4c5 ("selftests: cgroup: fix unexpected failure on =
test_memcg_sock")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.=
