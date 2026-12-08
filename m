Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.0.186.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705216;
	b=b2nnc7amLmCgpPuARNbZsB9tbw6tN0XqXYrs5EZd6zY5g9msCGUhvwwZ+ngiKUuniRqE
	 TS4QXPCUqFW3N4VrvbKPFVXYcswHgIFojo2ESUNiC6Bb9cyouDVvIEHrY+kbv54PfUL7W
	 eDPsxuCA+T+B/9F7U3FxR/+Vn4QdrluszA9iZUuRFYhuoeIeH60y6iq9g5/JK2BLVdGsB
	 tomOqg7QlEfO2LZolXJK9SQQgn0hFKPCOYTm8E5dgezr2byTpAkPoleM4577HDWovaxnU
	 19o4TLXz1D1GTVl12eABtuLYynHmDh7n0iXK+OYS3BKDO5q8gGzO5uFwIDihKBwMRSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705216;
	h=DMARC-Filter:DKIM-Signature:X-Thread-Info:x-xsSpam:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=92n1ez+t7jC4+sqIL6OLKpQbjRJggeni54Z7BxW95EE=;
	b=jrL+rR0pUVg2YskmAYCLPeocmpiTwSOzlMa2Rqk9SkIgEkIapZ/HdaXisQBJ53h2TZft
	 bahhHRv0HdJFS0drk8fjJGBx9L7pfGhu42vtqohqJqkpwiIfpfuhPPmzYO/W7eYKIgCuO
	 cZuFo9AaymKvJo+UaRK832aXBl3uHsDMHNl/DhISagAgXIjDbkqeA6nERhaR33pD/yuK2
	 tD7Pk1pVFbimYF4VGxAaTX1EEEQOw4cXs5BkUqJ22SbTPSiRLSiMD+1Nfs/cH8Ypce3xw
	 Fz2heC0DLIgiIgGKp10WrJR8h/heI+wTTp4Jk4aQRf1sy1gxiKN5l5tLNAxCS5EsWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nalramli.com;
	spf=pass smtp.mailfrom=email-od.com;
	dkim=pass header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=vLFTYYIc;
	arc=none smtp.remote-ip=142.0.186.134
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13743606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 04:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13743606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nalramli.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email-od.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=vLFTYYIc
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796705216; x=1799297216;
	h=content-transfer-encoding:content-type:in-reply-to:content-language:references:cc:to:subject:from:mime-version:date:message-id:x-thread-info:subject:to:from:cc:reply-to;
	bh=92n1ez+t7jC4+sqIL6OLKpQbjRJggeni54Z7BxW95EE=;
	b=vLFTYYIcXoa/Lnn8fufZoYfNo/QhVmWmhl4rEG1pq/NYw1cs8tEc3PAB8K421VoaBP1AuXLVY9RNLx6s5vZ/WkVQV/wV7vhrXsiJ5YajwXBIagIiOQQxPODJ6/QoANdOeUrFdVpPm3BIrfiRZZ1DvIg5dQbExRehheVJqWRoJLA=
X-Thread-Info: NDUwNC4xMi4xYjAyZWYwMDAwNGVhYzlmLmxpbnV4LWtzZWxmdGVzdD12Z2VyLmtlcm5lbC5vcmc=
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6bnVsbH0=
Received: from [192.168.0.216] (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 4C3482CE05C1;
	Mon,  7 Dec 2026 23:46:44 -0500 (EST)
Message-ID: <6cbc9ef9-925f-4e23-9888-9381f7c5d50e@nalramli.com>
Date: Mon, 7 Dec 2026 23:46:43 -0500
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
From: "Nabil S. Alramli" <dev@nalramli.com>
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
To: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, kees@kernel.org,
 akpm@linux-foundation.org, acme@kernel.org, namhyung@kernel.org,
 mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org,
 irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org,
 shuah@kernel.org, oleg@redhat.com, elver@google.com, brauner@kernel.org,
 tglx@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261207025825.1253994-1-dev@nalramli.com>
Content-Language: en-US
In-Reply-To: <20261207025825.1253994-1-dev@nalramli.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> However, once we introduce memory pressure, by using a larger buffer size
> for example, then we will find that the pinned set significantly
> outperforms the non-pinned set:
>
>
> ```
> $ ./fadvise_pin \
>   --num-threads ${NUM_CPUS} \
>   --io-buffer-size $((4*1024*128)) \
>   --timeout_s 10 \
>   --writer-init-disable \
>   --writer-disable \
>   --consume $(( (1024 - 256 - ${NUM_CPUS}*2*4) * 1024*1024 ))
>
> ...
>  INFO 2026-12-07 01:48:44.759    fadvise_pin.c:961  - regular  \
>    writer_ops=           0 reader_ops=     1447001 
>  INFO 2026-12-07 01:48:44.759    fadvise_pin.c:963  - fadv     \
>    writer_ops=           0 reader_ops=     3283220 
> ```

Correction:

  --io-buffer-size $((4*1024*1024)) \

