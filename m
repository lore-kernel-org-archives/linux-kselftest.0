Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065305;
	b=seRtHyM324i2XLHt4SayRhNQetC0GKsYY0FpYQL0CBy6brf4zbSxp94ZwG/9ztfgu5zH
	 ugPWtVlbOlIoiidWrT9Rmm+malRpPpPCb/YR4T0TOnujEuzhBB5R2yJplXN6S0EXkORIn
	 AkvgA12GCMOG8NCq5EKzGAq/03R1vYnyI/r3T+R9HjCJTJktgqekXjCyKp0OjMkIR0RS0
	 kwR4VWeXBw+l8VGGotBcmOVPFnM3zHe+AtMqkVFegUzp9hfK6/hvIg4+YdlVQbX+EruWQ
	 M/R+3aMHJ2Jjfi4zOca49293qW5p3cDuWj0YHZw3gIfEO0cFhozUpOOGhX+RR3GOfyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=/4Y6TnU55eacqDidvn3mesQVtKSWARObD/m4SG7OnK8=;
	b=QqSr8xeATei1W6s+MyqldNX8VcyIM4+iSWTOvXYVxGAb8huEmNCajDbVi+NAZuKtnR5e
	 Lw9mXAzo3vhAYF3wGG+jlsSNt2+XKQLzSh4JvjpHAPVK9Qq9ibbaszijRF5NmDq9sEIAk
	 eCAj/7Inh5xJKfeE2iFf/T6sG9q3vPP9yw5NziwTg5EjhUvnv55OE1WVdKw+He3DKmyu8
	 uATB//Zy3GBRYPW0P4qbTFxQZ9290sWijZ9T0jqVSWt9PC2NDgnBBcmUTAe4eTDGUArCw
	 FUZxLiEMYfPdeOkBFWOHFUUuJ++kDL/8GAykRE1aXVWW9qeEWHUojr89wfc7iXkr8rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="kM1cr/0L";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E45A606A31A;
	Wed, 23 Dec 2026 22:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E45A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kM1cr/0L
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJOIfm1706061;
	Wed, 23 Dec 2026 14:34:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=/4Y6TnU55ea
	cqDidvn3mesQVtKSWARObD/m4SG7OnK8=; b=kM1cr/0Ls3JUoK1nR2efffrdL3U
	u2HlzLBeJPjJ+ZQG/hagxpia/T2G9pFNYkoSLGIxWIGAkSEz3PyFOE1kDhb33swt
	9hoMbB67NsVoTAL4ObmfbcEekRmb4cAnjcCe+pFjUUZ9z+ob6njB/4ANxNTORfo5
	ns59uXLxY5XjUB4T0jteHspJUG+TTdbW6WYisZs5ytzlbTsgD0e6G7wpQUZrvkjE
	6fQAlGkNz/HO4yy8xd5/23Fdz9zIjBfO6qKrcQ2z7PKqZPr2Fy0/zs7D/FsOXRG4
	sl02QyA9FCPRfFdQkA5l1kkygxFKuRfgU8pBW4j8USVtWXV6ITKJxfldjyg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jqxchyh75-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 23 Dec 2026 14:34:54 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::3696) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Wed, 23 Dec
 2026 22:34:53 +0000
Date: Wed, 23 Dec 2026 14:34:53 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Michal Luczaj <mhal@rbox.co>
CC: Stefano Garzarella <sgarzare@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Willem de Bruijn
	<willemb@google.com>,
        Simon Horman <horms@kernel.org>,
        "Michael S. Tsirkin"
	<mst@redhat.com>, Shuah Khan <shuah@kernel.org>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH net v2 2/5] selftests/vsock: make terminate_pids()
 synchronous
Message-ID: <ayxMjdPpS8euv88v@devvm29614.prn0.facebook.com>
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
 <20261217-vsock-ns-loopback-seqpack-v2-2-27b740ab40e6@rbox.co>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261217-vsock-ns-loopback-seqpack-v2-2-27b740ab40e6@rbox.co>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX8OkWmNFiJUj/
 P6JdAYIBBVvR/AzoyPf/2qKPG9+c94qZhYmeeTo2W9DmVCJx0Qdr6Nu9zN/Vi6Iykkcbez/UYTe
 Yd3AOdcyUcLsVo0lkPY6f4Nb6KlL/FI=
X-Proofpoint-ORIG-GUID: BGSlgkWjcaPKW9ZgmfrT_WQxPxXCzzP8
X-Authority-Analysis: v=2.4 cv=IOOXmQvG c=1 sm=1 tr=0 ts=6b2c4c8e cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22 a=VabnemYjAAAA:8
 a=fecDvMlkzqMtkBKgXKYA:9 a=CjuIK1q_8ugA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: BGSlgkWjcaPKW9ZgmfrT_WQxPxXCzzP8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX+jRzhNayo0kB
 yXx/HDdaAH/ErFZM6yd9CxNGNLibhdVYoMmNU2T0IW8A0NLn7ceHbpXf8UzVtEb0BiDq4/HeUMx
 ufsne5wZz395juwC+pvcPYAdiEQgSGHorbuLIZmIzaiC9fW/QsDRlPKU973yRg7xeiC3TUl3uuO
 S4jq0n4uR3lHFvW+f/7UZdZq8y9wYubk/PvNJETTqZqxLLEoiSRLe/k/hekltpnQgK3j03MR2JO
 Pp+ocn7Lq8bQbaZsrD7U9fpYys8ECSQ4lK1uklk1eDbWmnYr2zQf9usfH4J5ilq66kVP7gQjyBE
 ZtI1RwaSZ85AzcO8xQnkbrGjGIDouEiqofkzSMYA2vm0xYe/H7yGzgFwaymo3UFSJAGVg0EVqT8
 7SUygC0gu5YbdsDB1Ydd0/1WSrRs/H0e1F/v6izFBrNJ9+fBQY65y1GQjuyHqpV34bnmWSAywRr
 5WJ0LvVnxXQ1p+aJvTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01

On Thu, Dec 17, 2026 at 10:33:46PM +0100, Michal Luczaj wrote:
> Cleanup kill()s socat and returns immediately, without reaping it. Between
> the signal and the actual exit, socat may still hold some shared resources
> (e.g. port number), so the next iteration can fail. Fix that theoretical
> flakiness: wait for the process to exit.
> 
> Signed-off-by: Michal Luczaj <mhal@rbox.co>
> ---
> Note: one unusual user of terminate_pids() is `vm_ssh ...` cleanup in
> check_ns_delete_doesnt_break_connection(). Should it be handled solely by
> terminate_pidfiles()?

I can't remember exactly anymore, but I vaguely recall there being a
reason for its usage of terminate_pids(). Very possible
terminate_pidfiles() would handle whatever issue was being solved too,
but not sure.

> ---
>  tools/testing/selftests/vsock/vmtest.sh | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
> index e92a5a81539a..48440ca32e9e 100755
> --- a/tools/testing/selftests/vsock/vmtest.sh
> +++ b/tools/testing/selftests/vsock/vmtest.sh
> @@ -461,6 +461,10 @@ terminate_pids() {
>  	for pid in "$@"; do
>  		kill -SIGTERM "${pid}" &>/dev/null || :
>  	done
> +
> +	for pid in "$@"; do
> +		wait "${pid}" &>/dev/null || :
> +	done
>  }
>  
>  vng_dry_run() {
> 
> -- 
> 2.56.1
> 

Thanks!

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
