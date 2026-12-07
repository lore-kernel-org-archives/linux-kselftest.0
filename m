Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681573;
	b=LZ85JXlqAdM5mPRDD72jqCfszNZRVUn3x73c3KoIME/Q3T3qYXLTKD9C8R94tDxc5bWf
	 yxDGMhUJE24+8KtX6IUYZ3iNnyi4swJSjb32h83EyCQH9DnqFjb0vWomNfgx9y9WHUsNG
	 9k7/8mtw0Q0owObPK7m2NR1ER7UNyhIN6TSyx9XKC6+S3PODzAzq8O9Cl2rcO4i+W95jK
	 oB+UXSMhy92P77O6HMZ2e+o+LcH4Tye8vuxQrXaVFjxP95yyhZC8lgst2mYfFrIn28zzT
	 WWtbuNDxpNrV30BLuq0BBnqi3mZWoXrH1LVf9HWFUyapSGEvcAyepZg+nzGcRX/z5gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
	b=m7M7QHSiiMdwOfueqWNR9vU21rKdGoB3CXyYsP54FgjLQN/Y5tao1gtFfix9NWHVYaMb
	 LwSXxEKchSkXdtMXmclD/CAj4boG12y2iXViBLmmqbt5kPUz2S3kXjCNbBYUwO8dyuL8r
	 bEFlVYFEz0EYeZoWaIMga+J7HpSwb3TUZ/FOzzRgrwvGakWP7kUx41qCfDJRVi2Qg0Pyq
	 4QrEmGO5yrmxfq1E1Wt/gZjpbyMvXgRAJWnhbFdCZFCvz2E8eJ6TeWspbEY34a/jQBzaE
	 4vRdHMcExYpH/NlrW2Ddq2ijO2VZWxR6/jiAbcguzyPqZ8nM/dwLkkLGKUGIw5zKPXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+xI96qR;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A5C606A339
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 22:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A5C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+xI96qR
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f040056fd0so1631015ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681573; x=1797286373; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
        b=D+xI96qR6QrwSDqT4D4tAnLxoRIxqUkRAP73wIHj5qoeO35wd8xohXse1gjTMLT6eW
         zF3G2UnFYZK1uttMkeThmKanFYXLXzW8uBWZ9fBuOWpMZmoJheGfPZa+BWqGKWYMDX01
         U3cLTF6aZZnoFX0FrFPzPWaNdZ2fktTq55E1DH/UlwNzlCzhfnz2OvsPAyORczWEBJh0
         ltWoK5HjtSJzC5SkI7CZbXiMPcJOcDZhpuULkkNplmOFUIxaTUmSKE61ECtI1Q6zAikj
         4dChIoapd4Ei52yHJqc7kCCiU2VvgaV2vmb/gRCQ4x2CO7Lh+GO97l1ZuYwmYE6Kzswv
         U0AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681573; x=1797286373;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
        b=zAmC0NiIQu2ydtlLq9DhfGdeA3XdwNFJkydhEGn1WVeFlMdLd6eEXMAOy1HXO2XCl3
         fyV4WWCd64G7EA79S4WmNqQX+muN2SxlBV/cjcQa8eAi+8NQLm9/ZyWAbIVC0tnItOU/
         ixRgtA05OLskiPyle7nC9KZn8Feqn7Be2G8Lzi7ZFLmr7X0cVTtZEXAUnkn0mmuJNHG4
         LAxtOMATSXFgthUrrJqwImrsULBhaNJPuoNR6l3anby8viD0zVWCFp++fCgLgLU0X/Vg
         wnlk4fa9Rk4MWi8BNDUKGyuGoKFFk+5surU6Ao990Prw+M1pUW/ryJ2TEVz1GYo4e5Pz
         czgw==
X-Forwarded-Encrypted: i=1; AL+hErGs9+KsBusnuWF+6LAJQiXLxFj4PqeS4MtuwYYGXOBqMd1T8ECkhENUQRzaVXyIsRYr7ppYTWdp2AXNWFH3WHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uESu5ix4Zff7bTdVvZ30iZW3JF7ObpRAQDV3WKTFj5iZy8/k755
	0cpLSynT6PDcO/QWbkW1uyhRkx0QfsfElz+fdMLuSS+mQFB5hqzF9cpq6LCmEH6+bEA5Iqpkx/D
	CJZqKKA==
X-Received: from plbll6.prod.google.com ([2002:a17:903:906:b0:2f3:bd0a:f7e3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3901:b0:3b0:9409:6969
 with SMTP id 98e67ed59e1d1-3b84bd4c8a6mr468375a91.19.1796681572529; Mon, 07
 Dec 2026 14:12:52 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:01 -0800
In-Reply-To: <20261123113435.1170711-1-fuad.tabba@linux.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123113435.1170711-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668116742.58383.3478586518842826851.b4-ty@b4>
Subject: Re: [PATCH v3 0/3] KVM: Bound KVM_PRE_FAULT_MEMORY by the vCPU's
 dirty ring
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Isaku Yamahata <isaku.yamahata@intel.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Alexandru Elisei <alexandru.elisei@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	Wei-Lin Chang <weilin.chang@arm.com>, Anup Patel <anup@brainfault.org>, 
	Atish Patra <atish.patra@linux.dev>, kvm-riscv@lists.infradead.org, 
	Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="utf-8"

On Mon, 23 Nov 2026 11:34:32 +0000, Fuad Tabba wrote:
> Changes since v2 [1]:
>   - Added patch 2, which warns in api.rst against calling ioctls other
>     than KVM_RUN while an exit is pending. (Sean)
>   - Mentioned riscv as well as arm64 in patch 1's exit_reason
>     paragraph. (Lorenzo)
>   - Collected Lorenzo's Acked-by on patch 3. (thanks!)
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/3] KVM: Stop KVM_PRE_FAULT_MEMORY when the vCPU's dirty ring is full
      https://github.com/kvm-x86/linux/commit/7c3f1b0b771c
[2/3] KVM: Warn userspace against ioctls while an exit is pending
      https://github.com/kvm-x86/linux/commit/fc065602da61
[3/3] KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring
      https://github.com/kvm-x86/linux/commit/0a4c6ef2d632

--
https://github.com/kvm-x86/linux/tree/next
