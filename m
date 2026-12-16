Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441989;
	b=jhLEuAVkTDt1D8UXdRVQ7wfSWLosq1zrqQXoSTzgPlg2HaGyf2qxozVXnuwJW3eFPXEy
	 6doAxjvMxB/x8zkkpCX7MKSqDteX/JBPW0wcB9GqtZJ4ZrPWwlJ0a6uxhHla+BSpXsvZe
	 ltoE/+X8HnT2uQkIFpgxYGCCR3fqpwcaFPe4bm58lDj5CZubBp//qPwux5T8CIGYWDW+H
	 ZzoZleXRkdDxVQOtFrwVQSYpbVjus930nTtU3AffzC5ci6IrF/M6FdweV46ib4+qgYy8L
	 G1RpspiVK/yCXXC0a1HpUnexitQR26Q6W1ji8XHGbtd1Snt+kjPK2stjNWllJjxW6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441989;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9XJMUx4biAp+nCQWrd7RIa39F3OMWmIVmwn514iuUBc=;
	b=bimkiAkkxjwXh7h9h8r12VOCeXVRfIXydYRfAaxY1zkrMzcfp6+4mn9h2AO1nZez+jbY
	 myfh8HwuzynA3Qyy5qZ+FdD7uMZX+rLyx3Ti6fwNjSKQhU/P+yA5V/vjc+LlYyr1l0SoL
	 zW3SDsSc7Ld8pqJC4dlh2lWKGjPUNsChKmtsYhN50tXeku8zPbInIDuU/KH4mQuKmnkKL
	 BBKzF8La+ubGRh3BwII97mY//gUPftLUHfSYob6zil2Y0L0QfO/VMkGaIPQXwAOZlfHPe
	 bNMPwTJ2AR1Ro2IKet/r9QzJJOLPShD5fak3vK/Q7tL7iMeGlVGEaOu88Fj0wGLrEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=LTJnVlGR;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EAE8606A327
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 17:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EAE8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=LTJnVlGR
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdslj-006sbo-QW; Wed, 16 Dec 2026 18:26:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=9XJMUx4biAp+nCQWrd7RIa39F3OMWmIVmwn514iuUBc=; b=LTJnVlGRyxWc05xqkk4ifR3XwP
	caRZw83BEa+t3LHFQvUzDY+0VRdjR361KuKUqeS5uhscB/MiQbmk8s4+BE78pyM+doSbIRnuLQB8K
	hqy3b1AV441hFZmKSbTSsYZozmFpG8U9XTM+Z6VLedIwJo2TummmOPhaTDCBCwFOoPU359PWwrpIL
	FI0B8M10J0MUe1Vz+YDxes6A28FLzeiBcBLe6TpkE2icfdAIFvmfX2V8McbrQ89gqeonlEN27/K9Z
	fDPy/a4MKGe6y2HioLugQ0Ubc3Utw988qWTOW08rDDuOLKVQQ2fjmx6kkFbcRfJ8OVTy4A4XF5imi
	b50v2Cuw==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdsld-0005pI-No; Wed, 16 Dec 2026 18:26:18 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdslK-00A3Wz-TB;
	Wed, 16 Dec 2026 18:25:59 +0100
Message-ID: <1bb5a4eb-c61c-4707-9fa2-e4076564775f@rbox.co>
Date: Wed, 16 Dec 2026 18:25:57 +0100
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
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net 3/4] selftests/vsock: simplify loopback tests
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-3-c9a98e4aeb34@rbox.co>
 <ayHMsEH96FgxXPgf@devvm29614.prn0.facebook.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <ayHMsEH96FgxXPgf@devvm29614.prn0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 00:26, Bobby Eshleman wrote:
> On Tue, Dec 15, 2026 at 04:58:50PM +0100, Michal Luczaj wrote:
>> Let __test_loopback_two_netns() take the expected test result so the
>> passing and failing cases can share the logic. Fold in init_namespaces().
>>
>> Signed-off-by: Michal Luczaj <mhal@rbox.co>
>> ---
>>  tools/testing/selftests/vsock/vmtest.sh | 48 +++++++++------------------------
>>  1 file changed, 13 insertions(+), 35 deletions(-)
>>
>> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
>> index cc7e34f721b1..efa36f56d8ca 100755
>> --- a/tools/testing/selftests/vsock/vmtest.sh
>> +++ b/tools/testing/selftests/vsock/vmtest.sh
>> @@ -1151,62 +1151,40 @@ __test_loopback_two_netns_sotype() {
>>  
>>  __test_loopback_two_netns() {
>>  	local -r SOCK_STREAM=1
>> +	local exp_rc=$1
>>  	local rc0
>>  
>> +	init_namespaces
>> +	shift
> 
> nit: would be nice for shift to come right after the assign/declaration
> blocks / before function calls. Definitely not worth resending for
> though.

Sure, will do. Plus tweak the variable order (per your comment in #4/4),
too. I'll be respinning to address LLMs' comments anyway.

thanks,
Michal
