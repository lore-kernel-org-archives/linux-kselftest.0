Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389884;
	b=LH4RgRiYGi63+5bvC+z/FDBWx3ZOv5BvYcHXkmvnKlm+b8yiyhr/yyDiecqJUTN6mLOO
	 skf9l/Ucju6tjqUOZieNhpZqpvY3AJg6iWtQAGgNtEct8sKMV4+YMylv0Sv4EgnTCiuse
	 l+lMGo29o/WCQixfJ6HtmyyPBPKpKfWfIlKWew5wvCSYlR/VmletGE0tnAK//0GW7lz1N
	 HXTYlYCZS0afQQ/HmlOAPzx4ORxCYpyQ2qhpMFmrTXFaT1K7iS9ViD4aY40H8mqsNQgNj
	 S374ise8dkFMmZ+Dsmwvk2+10z/IU303qtGiP3e+o/zMZlnZm7vDGyN1ynYcewW1bNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389884;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=XLpODxub8deDJvTLTGDHL7oo9k5AA3DkAo1rygjHESo=;
	b=xd8v09KNZ3AlYvPw4YnhIUj6wECqApRcedz4WgGrQlbxXBOArv0q+viY2w/aqylyTpOa
	 S3CaatQ0KVSg0GkYqnrfRs+UC6+ijdLZwG4bCdSxgzKQM53F0SbrOuIH3W4XVXFpNtUEp
	 uMg7pbD/khoJVbAMdtYR7XP/RKCNPi8qGXPmc24oCW3eORG7KVzcF/+meX3li7giftAcW
	 OvOnAMWYTSrzqz4dYcbbLOHA1i51PIIjLRKShcS1D936/7nCoJ/CXSF9z1IMnUI3Nbtw0
	 0KlFEEDDdqi9RWCk7ySXfAe67ZVIHrDn1MgVsAonIt3mTxxGZ53d0eWtuj3IUCkF42Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sQS5qH9T;
	arc=none smtp.remote-ip=91.218.175.118
Received: from mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260D3606A33A
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 13:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260D3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sQS5qH9T
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fGCcfr2MmNTQH1tJdOsnZpFbuvJwhokqWtvqGvVprBM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796389882; v=1; x=1796994682;
 b=sQS5qH9TG4TsMQZJW+qwyS6HBMHo0ucKIcDLnNaU0eAKW/q+TuNIkiVEvdtD+fJD0ZruQ0pX
 5qQNSiSnVIobja4EfP7g6tdRnHgc9a/+AziQ1rZoMvKdbsSv7WkYT50Jlezc5H9RuuJJC8JGZ/W
 owZygUyVEG+he6vpB5V5jvWA=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ae49d58181e272e2;
	Fri, 04 Dec 2026 13:11:21 +0000
X-Mizu-Trace-ID: ae49d58181e272e2
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso6391e87.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 05:11:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEnM1Ya1yRbjocNW5lJyKqCKVhWeI4BodnuaOBX74aO59dxlcMG9NLwJO1GUsmZ/mu94uLAWQHWNFJc0sJ75zM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sm9h9/Sa8vLrxbC/AB0Jlj8wd9ISFsrUxbP80QjKxhYzuIF1J
	8jgBaI31RVkbRuAo+pStYxMlkdGScmTTKq569cUJP6KF9/Jmg3QUL4ijfuX8D1UVyB9yZnu6Ccv
	Xd7hekdweVDk8zTl8NQXdAjdeDQPSw4sdwQBdkneR
X-Received: by 2002:a05:6512:3ca7:b0:5c1:4bd2:df42 with SMTP id
 2adb3069b0e04-5c3853721e4mr81999e87.12.1796389880016; Fri, 04 Dec 2026
 05:11:20 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
In-Reply-To: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 4 Dec 2026 13:10:43 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzc_jW==ohAmGCt4kmrOf7dNc=SRhdD_KJankubgT-PEA@mail.gmail.com>
X-Gm-Features: Aa3M54oOlvjyX_6YimEqw110pXHtJsxhj58J0L4xE4wVuC-7MRa3LKOjiZw2Q20
Message-ID: <CA+EHjTzc_jW==ohAmGCt4kmrOf7dNc=SRhdD_KJankubgT-PEA@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: selftests: Pin vpmu_counter_access to one CPU
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@arm.com>, Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Colton Lewis <coltonlewis@google.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 15:36, James Clark <james.clark@linaro.org> wrote:
>
> The vpmu_counter_access test reads the maximum PMCR_EL0.N from one VM
> and then creates new VMs for each number of counters up to that limit.
> If the test migrates between CPU types the limit may not be valid for
> the new VM which causes:
>
>   ==== Test Assertion Failure ====
>     arm64/vpmu_counter_access.c:483: !ret
>     pid=9165 tid=9165 errno=22 - Invalid argument
>   ...
>     KVM_SET_DEVICE_ATTR failed, rc: -1 errno: 22 (Invalid argument)
>
> For example on a Radxa Orion O6 with 20 counters on the big cores and 6
> on the little cores, this happens on most runs.
>
> Fix it by pinning the test to the CPU that it starts on before any VMs
> are created.
>
> Signed-off-by: James Clark <james.clark@linaro.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
