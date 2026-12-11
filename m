Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956131;
	b=OATBfGIr9Ct8jIE9KvZl/+HE3W57oXFeP39vteANNxc0rQqML2Py8FCwUOfa0MBDCkwZ
	 jRiUyF/y7fmwDQU2073PRlhbJ8U4+8WfDiUHufj/aqig96dddhvEzCzav/MG2rxJQBvpt
	 SuihL68YRR4JYLFORkzrRBdGJbM1oCS8ArvsXddzmfv7CW9k+V7JgxaWW/kBtyKAtvLMZ
	 fj9K95/m6yaSYfYwLMNAvIZ9bZz/38g/YghrmxQ99kDO2VS0S8gHjm00oOfr4IZVqS7QL
	 GG46yvwRslY1w1UTm45O6ZNXeXKWxUVbpawi24JpqZ0NFdXco8PBQPJ8b3BKcyfeLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956131;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=O5B9dfE1qEMx/egWLktYbeRjTlkjOx4rtaUn8XUMh/g=;
	b=qac/A2Qf37QhAJJpVi96xIf6at2bHHJFJu0e+iAjZKlB49IYuzyRQlf5OtE8HhwWtiU6
	 fUoWXVXdb9NDxJAp1GQw+aM63j5CHx7yjLKBaBZri3tKAz7vCU6a+IwCczMMqEM/s7BLt
	 eEuRNpXqRqi4yHiTimiv3MQE9z89Qz7zx4t+pGL/+MBWisqlWoOMgT3FzvEl7uKU+L9dE
	 LnuZk6NjsTIHlDB5VeU+KyJXhCdWq0i8U7hK9wXUi58BMXFBMy/7DT8VFEdrBKjwQ4ljk
	 U+CULkV2hO8Uq019hlzCF78XNRmJ2o+waNPlmuwPqhfPe6ED9/DEpuYmCMN+AGcIaMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Mv13cLwF;
	arc=none smtp.remote-ip=91.218.175.96
Received: from mta0.migadu.com (out-96.mta0.migadu.com [91.218.175.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9379B606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 02:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9379B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Mv13cLwF
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=O5B9dfE1qEMx/egWLktYbeRjTlkjOx4rtaUn8XUMh/g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796956128; v=1; x=1797560928;
 b=Mv13cLwF2Wb2+Tz5fgCEy0BCag4Y/LDveKFcL2sWi7s70BLzAyFFHPJCCEC+rL5Sy1Iv1GG1
 JDip6cCJ9jU2wTiUJdEY9Mbf0QFH+BKXf3kYjyKPGUVMqFgRv2PT5JCwAKvdbTAeH14HYp0mu3a
 t7ylbzH5uh9e3IpXFUtaOnWw=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5ab44e42de28c92c;
	Fri, 11 Dec 2026 02:28:48 +0000
X-Mizu-Trace-ID: 5ab44e42de28c92c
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
Subject: Re: [PATCH v2 2/4] selftests: cgroup: stop sending uninitialized
 stack memory in tcp_server()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn>
Date: Fri, 11 Dec 2026 10:28:20 +0800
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
Message-Id: <5C18E107-AE57-4BF7-89A2-CFB4DF8FCAB0@linux.dev>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
 <20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 09:24, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> From: Hongfu Li <lihongfu@kylinos.cn>
>=20
> tcp_server() declares a 1 MiB stack buffer inside its write loop and
> hands it to write() without initializing it. tcp_client() throws the
> received data away, but write() still copies the whole buffer to the
> socket, so whatever the process left on its stack is sent to the peer,
> and Valgrind reports the write() as using uninitialized memory.
>=20
> The payload is irrelevant; use a zero filled buffer instead, which =
also
> moves the 1 MiB buffer out of the function's stack frame.
>=20
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for =
socket accounting")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

