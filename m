Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652960;
	b=UkEIPKwe/L0mHjyx8WvrStXXYUJLhXljcOyf1D/8pGDiNfxgdiKg1dx8xPnvBvHgY0nu
	 a2HzPlcHEdgwWlnoAPCU15oLcst5VLHhrq6Y3Z3jHL8DJSNYdXFFx7dHoU+xxHl6KFzK0
	 UU3GyLbEijffpCf/hJ1SbS4O4xq19oWA1fDi4O1PV40MtMbym4cwnqDaGXNenqHiCqjay
	 v+oOddfGJaf7gnGkRj75TkXEPYUxL5ekmkXuJNDwtGYuYUAtK/t8BXJ37SxiQE+zVYine
	 hzOW7QqyX2Bju+YDMxes8PPF8DUBu7lvnqPTt+I/Dws5E3rx3n2ow9sW9N0T+iifXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BaLk9c2L5cnupZ2nWE7muKaL/26P4y6NZGpXT9YY7+E=;
	b=5l2zLwD3RcNBkbSW6fOklhUkdmS8S876Esv+Dx9iKpuRNLg5V0HNNDYoIDOwXhDcuZzF
	 cB+okE7lW5PtbxO9HemwcPQVbUb/mZLSAxZaIWtuqd7T02fbavQ7KE1RiTMkoG+2MTEfJ
	 bxz35o2UmxJOZW9Kl/kQk+DgUhzaLf3u3F8BIMVoJ24HgDmzZGRLN3y5iMcE9F90xQfcz
	 LAXV74oyqqRueNLb76auqxS6Hnr6XU1dkvqJv+KhwkadeVxF2oPOownD6NxW2Brz+bUXQ
	 8sJPJLz1Bve3YxAMpQ2CxS14WhQ6gTCE5i69jZxRXI4SvS0nwpdyS8O4DMTtSU0sWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jMZcJoLi;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF02606A33C
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 14:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF02606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jMZcJoLi
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso3720980a91.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 06:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796652958; x=1797257758; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BaLk9c2L5cnupZ2nWE7muKaL/26P4y6NZGpXT9YY7+E=;
        b=jMZcJoLihJqwUWNPN7bPVBUqAL1cvHjmLjDf5QUavjkidI/c2AYyEXTzYVyu0RC81S
         Qw6WK0gO02AC/QgtCYFqobHmRzV0CdC0aPsaa/crN9NBh2m9O91dmVBhnbnfykkJdyqm
         /x29QvVOS0hlVcgwf79Zkfw3x33xdy02fr3MhePuqoStHtJsAnrdZ7XfcUhCYsnHky2/
         QDPgedeoUUx3obrkk0h8H17oNJa9xyseiByu/dQnI2eaSG/kmWWGx8eIMQqiF81fwG+o
         yEe4NuruBXQpc74BlFt8TOoVdTA1r9WY2mdNjodGJjKapYdQdxJVMtEquNYBSb8K3ugB
         XwIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652958; x=1797257758;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BaLk9c2L5cnupZ2nWE7muKaL/26P4y6NZGpXT9YY7+E=;
        b=eB10D5qukm/6CMy07TOCpGxPoMUgG3D5w9hNbreRQM1VJrv4bGF8gpsHVA4nLKD32h
         qmPwyzvXQM9+xKCqqJJD0MKYRPXVK26Re5tkhPrKaBsXwqa4ekVvtZRu5XoVKaXg0o8b
         3HUqaRlNiotmHTyuyUKbiTV/YikXGxYf3+ocgXYqW607jqICJ5VF6c2aZjFlq2nNM3Dm
         vWWGygeR8q7x7GoLnvQieEUGajKSSlCxj9VLm5xO+kmzIlEWgIgzTh8MbxVIEu5sw/I7
         K2xolwFXVi0x7z36/y4PAey/j5EOrDH5bGaP5bDfVSpMHAUSnTH77V8la4N7o6HbpXpq
         n2ww==
X-Forwarded-Encrypted: i=1; AL+hErH3WnEXVjfiQ+mig1y1zeebQ3LQXQ/8OEQNRV18T6duzPk+LBDmJAkb/JLbtohKNm3rrKRrsVDC0RZdded3QM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0IUWbsziEKHdYFVQQeuWbD63M87RYmZTPCeTUjU/lnzWdaHxZ
	42B/zULSl10GH/hLEPdj6DWQ+tRGKsdvMtrPqIV5uu1QtuERp30wQQtjAirqEr1u3AdWZWbx56L
	Tj/0dvg==
X-Received: from pjez9.prod.google.com ([2002:a17:90a:149:b0:3b4:c0b:389d])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4d0d:b0:3a8:337d:228a
 with SMTP id 98e67ed59e1d1-3b5e05491d0mr6136748a91.6.1796652958296; Mon, 07
 Dec 2026 06:15:58 -0800 (PST)
Date: Mon, 7 Dec 2026 06:15:56 -0800
In-Reply-To: <20261207060851.53832-1-weichen.chen@linux.alibaba.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207060851.53832-1-weichen.chen@linux.alibaba.com>
Message-ID: <axa_nCiyy2RwQGs_@seanjc-mac.roam.internal>
Subject: Re: [PATCH v3 0/2] KVM: x86: Fix stalled descriptor table accesses to MMIO
From: Sean Christopherson <seanjc@google.com>
To: Weichen Chen <weichen.chen@linux.alibaba.com>
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	x86@kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	srutherford@google.com
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, Weichen Chen wrote:
> Fix stalled LGDT, LIDT, SGDT, and SIDT accesses when their explicit memory
> operand maps to MMIO without a backing memslot

Why?  What is the motiviation for touching code that is technically broken, but
is almost never used in practice and has been "fine" for years and years.
