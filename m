Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681594;
	b=Jlq8O6fR5BBCr1hzT2gjCVCjzkREXjrw1cFshPNHqSiSQOoduVk7z5hZdDo5TKhnS4Uw
	 0yPYl+NZX3wNkwNzLcwrNmwkL7Y5dD8pBLfZCVMnIjGJrHag77QfuaDjvrSbXwKM4gVH8
	 eSL8Mh7QZ9vkw+32yRiA0LzCPO/ynYbm5Fo/mwU9k9PTQ1A10Sqiqn8sOzVJcnc5+es6Z
	 Ls5d9sd5fYUEc/M6DnEuLqsM0ZZkT3st7O7sXzMdQTOWTsdRp4YnFMYzz9HXdiW8PjPeE
	 o2bQ8jKA//WaFRB6zBjeHj4JutnRXRr3Zi1GNcu4lh91bLEK/okFM/D1jesiaFpQuGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7O10CRhWtOhHxZS0/RhyOawXoDvxTGbrY0jfNSakU/U=;
	b=zUxsA7xhyMoBvrE89WtA00u5NEm6clrWidEb1C0rbk4irmTizZsdv0SYuc5dyepIAAY9
	 EOQD0rfdom8w/BEr72BlwGHy5stfvfhouj2SKVVrKUcGcZZdSIMrtuiQwVkhhHIBz8voe
	 dOIDAw/hcdl4iAKnSXKjihmD3zcpNrTeDegAdj9si/RVnbvpyZhNlUp0OgrXS1UgHgtT4
	 JNvJoyFQKCK6UF9km/fn2o3lEzdp20GRphkNZBMDrO90t+cbAP8hv8JCy9YDxaohJR5or
	 SW/XlKpq6B3m16pqLY5lvgiDba74PXt7uZVP/SHK2n1MjSiu0X4hKWZKYJfejyZrkOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Sd8czA/C";
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205C4606A33A
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 22:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205C4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sd8czA/C
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso141835a91.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681593; x=1797286393; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7O10CRhWtOhHxZS0/RhyOawXoDvxTGbrY0jfNSakU/U=;
        b=Sd8czA/CQmglFuLaSIM/YpfmStMh5YGp65YibHqIR1iNRHuppDdVRpy+laE9y/WS/V
         JKljLFSbG+CUhRmjiacBIlk6nMqKTKl4DVlTIHzef9iRWYk1hK52PGBnONnGvadJO6oG
         +2pczg2VNRDefz3wTwdSQv2cm+cskPCleKLD9eBmrhgFp+qAjN6S+6gFumMHFOL7Unb+
         55VRgx9uS/YlJbaV+lOgmHxLd++opBjXedwkUeiyRku9gmt9n0OA7/7EVFxZkRCE0GOQ
         xUOaHYGjWygxGRenuI3iBejMF3ZVfEFzMGYo1i60F7FDPBXDnYgoa5kDegRcsLkuNrF3
         Pgfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681593; x=1797286393;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7O10CRhWtOhHxZS0/RhyOawXoDvxTGbrY0jfNSakU/U=;
        b=LajRHvABygis1GdjIaJRaNmBI0uaG0b47RiLCtmSzKXEoCSRugDuO+0Ju0C7Cy+9ZL
         gLkOxGKFpAa/0EZl6q6VZ7DCdtE6EEghKyD86w7i7aD7nnS+M6I5rX9Lc/OuSFlihxqR
         R3ordQUA+lBN8gVSujG9dww2UvzL2Oc79i+PZxCSia8Q+yJtNmJFKRvBM3p1/4HpgRhU
         wH6a69UexPLUmVnCpHvclqagPqLZOaah1Vl6ljn05kZUBQmKgdmmvHceZlgeMSd34CQY
         OFK9dJecTXUyK78RORkzIPXWtB2iKvqud2AWL08k9ZHmqxca4NvfOmStE7IlVx72meyD
         VNqA==
X-Forwarded-Encrypted: i=1; AL+hErFbql/MAMUMRC/sEyyuJM+r07AQBBjTXf6kuQ56Jysqw/yWg8WN4vx8QHtNlc36zGTjOYtBOPxgIasktZ9jOXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOX+i8jKbTNBqPdci305oNgmd65iN4ScYqQgG4rmDCcSLSpG/D
	nHZpo6M7fx/fcf73Uv83anpsJZEwuDGmSdSuZ/GYeLQEfxJC0wpoxiA8qOh8Q1HswSP2e5sMP55
	sxl1Bjw==
X-Received: from pjbqe16.prod.google.com ([2002:a17:90b:4f90:b0:3b4:3183:3616])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3c86:b0:3b3:fc1f:a5c4
 with SMTP id 98e67ed59e1d1-3b5e06924d6mr10230884a91.20.1796681593332; Mon, 07
 Dec 2026 14:13:13 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:09 -0800
In-Reply-To: <20261123153238.1036972-1-smish149@asu.edu>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123153238.1036972-1-smish149@asu.edu>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668107999.57624.13231543640297473648.b4-ty@b4>
Subject: Re: [PATCH 0/2] KVM: Fix lost dirty ring entries when a vCPU is preempted
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Siddharth Mishra <smish149@asu.edu>
Cc: Shuah Khan <shuah@kernel.org>, Peter Xu <peterx@redhat.com>, 
	James Houghton <jthoughton@google.com>, David Woodhouse <dwmw2@infradead.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Mon, 23 Nov 2026 08:32:36 -0700, Siddharth Mishra wrote:
> A push to a vCPU's dirty ring can be interrupted by another push to the
> same ring when the vCPU task is preempted, which leaves one entry
> unwritten and makes userspace stop harvesting the ring.  Patch 1 fixes
> kvm_dirty_ring_push(), patch 2 adds a regression test.
> 
> Found while fuzzing. An AI tool helped with the analysis and the patches.
> 
> [...]

Applied the fix to kvm-x86 generic.  I don't have bandwidth to review the
selftest right now, and it's non-trivial (I'm not entirely sure I even want
to carry it long term).

Thanks!

[1/2] KVM: Disable preemption while pushing to the dirty ring
      https://github.com/kvm-x86/linux/commit/8edb2a45c382

--
https://github.com/kvm-x86/linux/tree/next
