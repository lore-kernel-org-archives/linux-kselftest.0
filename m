Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917097;
	b=Rqgqr8pfOUBcV9yNPiARw0dpSVEvJx5rdfX39eGh6zkiTYhvDoaxbGpFms9wkUzYsDIa
	 EvJInFM4nd5nTdQHEVkjgwkGNfzIz0Ldf7pWVEyA/2r5BMRv/4QbtvGxbJDp15A9A6JN3
	 w/lsKs05TJpvqalN+NoSWGT+UXF40QdZaJ52jOnFMKbpv+c6w4okTPuBsJ6KZKDhzgJho
	 EuNgn01W1zesGLy8SIYJbp2M8FvID8ZxJl4PPK4x7aHdgJ+6p6mYCbaUbL0PysQ5jOnOI
	 QJJlJjxLWOsb0NY4areo4VeZY51rkE2VNY6XWSXdNrLxkiFAZ9XdiaLf/4ts1z3HctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917097;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ps2EKE9dr6anmWEvbvgLkatjIfKu5MZ98nF6+z/h6ds=;
	b=zyFUIa9f6hEOl5mIZG9OdWjR8ikXnnDViXm5/8wH6mvacQUfvhIu7c5ss0sP3x1CMa+f
	 bjU79n8dRypJdRv34gvsaABDraSSougN5uiHfg6nFXFiHgnz7SbhqbM81eyYxaabTxakA
	 Omfp6zZ4ppmudcE+h50grBSbUplST2v6DhooSJA79exf3pz14RE86u+w+Xqm1Sz7dK7ZF
	 0jL8OiJLqvwVhmkVcweQX0nGcaCrIoVH22vWoRRSxsOgMfT1aAxyD9NHqawSUt/clKPlv
	 VJP/eG5TEm6HeoqlYYnnM7IwEeaUr87fxJpT8Me/sxwt1dzFlBJEcwvd6saCe6BM1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PSMbCh+G;
	arc=none smtp.remote-ip=91.218.175.199
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81FE606A336
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 15:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81FE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PSMbCh+G
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lmxu63FWp3XPAHXwXGVodKkeBBNWXr3e8+BiSZ9o540=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796917094; v=1; x=1797521894;
 b=PSMbCh+GPO3Pr1aGtt3HT9MajZzMoxgs8xY6xPp9dE8Gmd/86+V5La+ODQDzu7L+stWzZgjN
 +NoHtVE3L/zusQr3Pgqub7DcnEnBGWvj63UQzwsGByxPU0ZmuBwupohZk3gMjx20jBMrNvapdfY
 C/fIgAxXXvRIELcV+sU0W83w=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9b148fe5b7c844d9;
	Thu, 10 Dec 2026 15:38:14 +0000
X-Mizu-Trace-ID: 9b148fe5b7c844d9
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso8593e87.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 07:38:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFx4ewMo4tfLO2EM8CVyb6wISDJtRO24PDz7PaPAJ17jxCGO3oL/pPbgqdFhEe35eb6jZaqOwuyukna7mNduhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtU/Wt3F/qa6R5B95tED1b/eb8EqyiYBC5FhlzmOh9Mp60gjqR
	yTkErhrXU2lfh9NKlWt+N+ckJFa+HFa+ca5ihvT3QQdiFyGclvh/VD8HLtmoL2EIOBLaXJyEuBx
	MxNRbhdp3ZJg0BS6j25eK4BCg+b4UfS3+hJYHSi6B
X-Received: by 2002:a05:6512:a8a:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c4e997f034mr95003e87.29.1796917088767; Thu, 10 Dec 2026
 07:38:08 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207142851.3709151-1-justin.he@arm.com> <20261207142851.3709151-4-justin.he@arm.com>
In-Reply-To: <20261207142851.3709151-4-justin.he@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 15:37:32 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
X-Gm-Features: Aa3M54peUTKjEVvCo3OOdci8NIObjUJo_GVUAUCRWpEjbfRLEKKRhyva5oWVVPk
Message-ID: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] KVM: selftests: arm64: Test pre-first-run
 KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, nd@arm.com, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Sascha Bischoff <Sascha.Bischoff@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jia,

On Mon, 07 Dec 2026 14:28:51 +0000, Jia He <justin.he@arm.com> wrote:
[...]
> 2. Pre-first-run KVM_SET_VCPU_EVENTS: all-zero events do not trigger
>    early init, while SEA injection with NV_frac=0 and RAS hidden masks
>    HCR_EL2.{NV,TEA} RES0, commits the SEA to EL1, and runs the EL1
>    handler on the first KVM_RUN.

With the change suggested for patch 1, could you also add a case that
injects an SEA into a 32-bit EL1 vCPU before its first run?

Maybe you could also add a case that calls KVM_PRE_FAULT_MEMORY with a
signal pending, for the -EINTR path from patch 2? pre_fault() retries on
EINTR today.

Both could come as a follow-up...

As mentioned, I tested this patch with that change, and it passes.

Cheers,
/fuad
