Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622045;
	b=Swh2eQRKyZzX8H5/xA+U2+wVmUfPBsUNAW9GyzmzrUjBZVYX6/VSdYpWhoUi7G7/F2kZ
	 Ac3b3dBKesSsmepHD00pS9ft3w7T/nRxxTvoedM5OtL8bY0vI7dMDOsuLtwFLSrRYKV4i
	 TBa0E62bTxjOqcCRXXJLaAXN3sTf2jB6lQnlfrPCguUWH8T3zlJi2DZWInMjZqkeahRK2
	 dK9UcMOA+vs6UEbrJxuM8CFtoqekOjc0reDeu+Gr5uqcU55i120UgqDGFVgUKXQjsP0IJ
	 Y/VpfqvKuk9QALpjFv6D/VSACXDrRoW0B8WU0djULKwJo2oGJzFssFegAhp3wyuF4fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
	b=wpj3JHNOqLcTnX3S1qVm7PNlXAq4yTfFkjaEWSHJ+piiMZ4bjA41zzrsIL3uuFVJf27f
	 13VPsgC1EafeWI+QsPjMYNvUC8CO4Xag3XItBR/L45sxSMSrak+eGhpErf7y0wTkKHI/+
	 xnBAhXIa+3i8MH5J0EAplbVaizTMoN90mxsFczMTCPQ+20tG1icQWEcehRROeIl5kUcyB
	 wyPQbKu7ZqpMWJbWETClFyH618QB+a4KVAbvyEDQKi2mXzkADSkgWmhRm8LIPCPajjaKW
	 kMFgKdkGK5qm0Gcsjnpqba2VtXYq3Vo/WVSgHyT2221JcdEQyGl8Pxtu3UPMN/jOi7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFvz65S;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE1C606A68A
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE1C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFvz65S
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd84544573so46317315e9.0
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 01:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622043; x=1799226843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
        b=zAFvz65SW8pJrdWK2F+wFSZjgfxBw9sfDt+vFPY0SgrKSJqtI+R7sTl/vZ3pyWXhjd
         QNBFqA29BUKzUUfTQRIeuDh5oKF0ZtDVF5su+Wu3w2l5/iKuJmbWnmXhfxQsn3dZkOq9
         mlVxBVEKtyBL1XcV0dSra5WzSp0DJGQ+bg/VsgOXRppg5faS2M6lWyCAIk5hj6/WAwd5
         JsrQNGk57rLSglfuUxFsr9uZVPQC220XRGNrTRoYLlKmA2xGistg5UMchsEIdAXYE1tR
         pShPHsZwKtH6Agj2EH9jLt0bUkr3XLj86mK3luYRsQ3bPVmcub93EPz10GT4qb2/1wm1
         iJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622043; x=1799226843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
        b=tQMqsvG7DwLHymeXFanIbelJqiU9jwnKuteL+w9VxwlsX0qfdv7UE7bhyPrtQAtfyy
         srARCm78kL1lWf7Pz7yGhARICrf7zpK7cNSw+4voynzhhni2X5eMAygvrfccsHUDqWN/
         fON+ATn8bhZRGGogLkRX9uYLNW/Dz+r82Bt+PuNKFZgAkjNc4th4/0tU0O8kRfylrWDu
         58BK4XlSqBUf0YHzy3klBKdY7AZ45qli5L3ZfUL1HOoGQu5pHthEiNizuuZEPKZI95Ro
         f45rrpltMpCId5rE3E1CD1ZDhymaxN5HXefeq40iURFy71qT0gvD8Ca7WtDODZNYhwnq
         KlTg==
X-Forwarded-Encrypted: i=1; AL+hErFBDJmFgQ59gjea6GaS+4+V8B7gH4MwHcFKbHbWrMDDxAehGp8l2izONtFNimx2sIPSFp/WxCPBFf3l1vbhH50=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeTcla2eYBpkD0PZXGmX2ROwb+CJYUiADtm+1ATlfopJ81B2od
	dUH+mrezVXOL7DOshMWj55JYnc8LCv/TFxaQ/NeN3BvXni5rd+JryRZY
X-Gm-Gg: AZFdTZd01yuNhj/Mkus5HDudxRXSvINKJpz0sLFeAx1AHphRho+Q4F4QHRwJ/jU9mJE
	WhqwCHqI6rH8M8ZEdUeQg/HMSbbxH2AGsfnMg1ZqJfTOmBn6x5pTtbh39K9+UqdFGcHW7hxJS/r
	7QA2UzkN9MNnUGTF9bvuv0QPKwL9b3e6m9tRYxwNQ5OCmZpWp/HoyGxsMppXSsy+DY+X3hQUwSN
	xZXpX8Y/yzK3BSukMEyGpR0WdHY0YWSk2FEO+XKo5qHmReRx82WMpTqB9OuR4nSzOa3SXCkt6E/
	XV8L5+nLtFWQ25y98DkyK6PeomjHGkHMxp7PcPjKjX7CLeSyN/2E0gbuPuNvCZbKQhbQkk3PSJB
	zsCaLK3mwbugEoA52IwcpquGv6Q15aBaQH3m0iOOekjAPsc8qZUgAHuabf3DQRqCY57PKE4DL38
	0t4ICqBqEWi4oXXdj7iHfEL4zWin01i9zz8bv9iiC1jCPd7Fve6DksthUz2hUbaZAhnO/8jQijk
	FBYQJMa56W/JnMmOpfijNmFpbYDKCEMIw07BTYyZY2faUyGQ8w0UPpiMF6JKU3FhTrw3qGqwAxI
	Qknq0vUi+WOS0T9uZfLb9gktkRks806vpDuJ068zXz0niCRN4q7wSXgdYne83VH8gPX1jESJ5iB
	YXcUT+uHvN3z+r9r2eRCL7BouS14DCeJgatY=
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr380768115e9.15.1798622043467;
        Wed, 30 Dec 2026 01:14:03 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:03 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 1/4] KVM: arm64: timer: Don't report an unexpired timer as expired
Date: Wed, 30 Dec 2026 14:13:44 +0500
Message-ID: <20261230091347.346701-2-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

kvm_counter_compute_delta() returns the time left before a guest
deadline in ns, and 0 means that the timer has expired:
kvm_hrtimer_expire() raises the interrupt, read_timer_ctl() sets
ISTATUS, and kvm_bg_timer_expire() wakes the vCPU.

cyclecounter_cyc2ns() multiplies the distance by mult in 64 bits. When
the deadline is further than 2^(64 - shift) ns away (about 37 minutes
with a 1GHz counter), such as an all-ones CVAL, the product wraps and
the result is the remaining time modulo that period. This is only ever
too short, and the callers cope by checking the deadline again and
rearming the timer. But it is 0 when the distance is a multiple of the
period, and the timer is then taken for expired. With a 1GHz counter
and an all-ones CVAL this happens for one counter tick every 2^41
ticks.

Without a wrap, a distance of 2^32 cycles or more cannot convert to 0
ns, so a 0 for such a distance is a wrap. Return the longest delay
cyc2ns() can express instead. The timer then fires early, as it already
does for any other far away deadline, and the callers check again. Every
other result, and the fractional ns carried in ns_frac, is unchanged.

Fixes: 1c5631c73fc2 ("KVM: arm/arm64: Handle forward time correction gracefully")
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..f18c0f1 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -245,12 +245,27 @@ static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
 	if (now < val) {
+		u64 cycles = val - now;
 		u64 ns;
 
 		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
+					 cycles,
 					 timecounter->mask,
 					 &timer_ctx->ns_frac);
+
+		/*
+		 * 0 means "expired", but cyc2ns() can also return 0 for a
+		 * timer that is far from its deadline: it multiplies in 64
+		 * bits, and the product wraps for a very distant deadline.
+		 *
+		 * A distance of 2^32 cycles or more cannot convert to 0 ns
+		 * otherwise, so 0 here is a wrap. Return the longest delay
+		 * cyc2ns() can express instead. It is shorter than needed,
+		 * but the callers check again when it expires.
+		 */
+		if (ns == 0 && (cycles >> 32))
+			ns = U64_MAX >> timecounter->cc->shift;
+
 		return ns;
 	}
 
-- 
2.43.0

