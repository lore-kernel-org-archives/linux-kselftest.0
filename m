Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543405;
	b=jPM9pFbBgF2ZVYyvHKEAkXiVmTM7gQjK+MDXD8ZUKuLtj4witc8DaFWfr5WwbvGTiS7t
	 IaaNlQ6NaWJePehXFPjcbLtYIHqbsEO0tCyfUnvurFL7apVfxOyxxA+dnwUWjVrW4Zqo1
	 5e7gr0pGywjTU8rBwAXanBWJqUaDz6kWthD8X7uBC8W1XnfLM1DwhxNqYmdWf/1u5kBkn
	 aDhCl7DnM5mz4YEkSIRZCCvd5xZqWj3svsqazyyO/R71eU1nrVdB69gcaarROYJaUc2d/
	 NxDDxol3JeLcc+kJDTxoYTwPeN6n4DeEPVmj52fFDU/PBsbuXtIDoV7gESNS3LaAz2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
	b=DfZC6OObQx9U059pk3J0yKHQJcSD9G+wzLhKaZSiLQoq5xmcswa8M3lvK22mte1Y3k5j
	 Ciuq7QyJl1SZmaXfiuvC7tbx8nmL7aJd8lRCYrTlcPY0Pu69autixFqBLO6liqRKltbWV
	 3otRLFyearFfP2LJbs74jI6yUCi9BWyfFNnVP9s8KuRNLNFpnogfG34GoWcxucFr+fzz6
	 fgKWB+Pb+k77Ob1+YG3seNs/N91C1gobaORntSfWx4K4I0hPTvLgxBAVvvL46WdNzgcrj
	 dQpoLnK3oXuGGg+jGlY1ydLAyeCxOmAonq2VIk39bvalyyAAR7j0Ukz1NGbyvvzULRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UryzZgLf;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F774606A682
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 11:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F774606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UryzZgLf
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1857487f8f.1
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 03:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543403; x=1799148203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
        b=UryzZgLf1e+vsEmFtzQEGm+TENOs38ot8pZUrKx33sAj321dCY0qWk6/MHsbxGmHzz
         6HO/cTg+xg4BDDSdTnB0epb08ZlMxfwgoXjOwZdblI/hjYTeF0aK1zxW0HSm5qohgWaR
         Tqv1S12QQ7cVnxzRJvWlk6GA7bzi9TdTUTQmYWzkBCBBwsgGu3Sv+jgE82k3gn/9G7Sb
         voNKVfXIy6dfO7lgdjYztvGUPBFBm+AJ6BWrEehcxSDxkzkI4Vj0JsVXAZCS5GEUuCFn
         5yaj5ZLxyq7I1Q88bVBUa3eL5L0v/RrzWI5xzyFSuv7H2w4TbH8W9SrcdPhkSl/uJ7Il
         CSrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543403; x=1799148203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
        b=cl/u0X5wFZt0cMZ8oMqfuLa7wzSW0hh9AMLWdahgBH+ccRdL5s2bdMPi9/AQ1ZdD6r
         jJ1PszKN89gzAYU6wy36WpDR1n2UmMZvb146GNuRhF9zgeVbfouaiF4e4PzHHSYhCY4E
         sU8zWQJswqY1QAi1gBAUIcw1rHHPo9X45MC/ThkkCXD02mNxLhW58b438ulIs3lNSC5S
         gx+kncWybe6uwWAy06isc2Um8yM1U3O/uKc+EbZflFAuDVxwvoJHCzGBjgIFopHo3cMN
         cKFub+PrI2pX+JB8C/fOTZcrastycpy10vPtGxTzkc4cvUDojFFG1YzBkx9nY3+wx0ET
         /4uw==
X-Forwarded-Encrypted: i=1; AL+hErHMSaSstgVn0leQZY4erM8hmS6oDo94pC2/yTGk9FS8mVyryhAK23AfbnFq6qd1M98m6Qw8xcte8yqiVOcfyGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrZPYdKbXLr2J4Y3+6hOxyxctH3ANWdkXZ41sGuJ1cOX6IthWk
	emnM9TaDcZSN3o2u6o5nfWoxleUP+FFJKYA4ekI/KKSQDSxGJeALy90B
X-Gm-Gg: AZFdTZf70gXSK60skiTPsGr39m/Sa4VqNxqWe28V4YtxuoAbArF+2DteOr/j2p0cm7g
	pb6nypqIobayKSr26rkyJqY0Wqd/DmkKV4VvKdPcfnEoTQCJDwGpXRJG11RMfUvXbKfYTJafOFA
	2yCazNYCPO23FQkdFxRsrGEniJ8KRaC6xBUr+f2kTSDn9sBzU9mFAaI694Ltf22zBXHHbkthvZR
	Vn0BCeZ769L1CoqJdESYP1/zkiwPNAJOYrlWS2mnkjneg0nrk+VbBV5b+xhajbINdqFn5u1Lc3W
	dVsnZC5eyeh6SqV2xZgL3sAHagVCRH9M83hgo0ucUu/8tkp8lIL6i18StEry9bWjaCoAQ+pZtUt
	mLInPi//vFC4O3akkQyc6Z1HpBJ9QJ0LZiZmJLsB6ejR6GB8sCRlLDwNc10QH1RkJeukSYtVdHR
	7kHvHMUSCx18K2XyoUZjhIZ4c+OX+9Uv4jM027jcYH/OrC6hyTr5vq7QEYLk9rleSIAF09knDkT
	4P/yLLpoPss+Pu4Alb1qlFvRZlPiU8kaDx8AFobpLcLGgyX1UsIm9QjGRN3dWXNMUH0AJNDG0qg
	jjo9FbrF/pXIoRSga9NLoDiivLSmoUrZVqdEGNegFpFB9XxqQLHR0tl7l0K6dSguTHmjslwGyyS
	uK1gwGjobuNTgbQ==
X-Received: by 2002:a05:6000:25c7:b0:4f1:61be:3931 with SMTP id ffacd0b85a97d-4f161be53cbmr14729184f8f.34.1798543403074;
        Tue, 29 Dec 2026 03:23:23 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.57.171])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm11330416f8f.22.2026.12.29.03.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:23:22 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Joey Gouly <joey.gouly@arm.com>,
	Haseeb Ashraf <haseeb.ashraf@siemens.com>,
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
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Tue, 29 Dec 2026 16:23:14 +0500
Message-ID: <20261229112314.369596-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87jyksmpdf.wl-maz@kernel.org>
References: <87jyksmpdf.wl-maz@kernel.org>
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

> What do "early" and "late" mean here?

Relative to the deadline of the guest timer. The host hrtimer is armed
for the ns returned by kvm_counter_compute_delta(). If that is shorter
than the time really left, the hrtimer expires before the guest's
deadline: early. If it is longer, the deadline is missed: late. A
wrapped result can only be shorter than the real one, so the hrtimer
can be early but never late, and kvm_hrtimer_expire() and
kvm_bg_timer_expire() already deal with early by checking the deadline
again and rearming the timer.

> The wrap period of the 1GHz counter is in *years*, as per the
> architecture. How do you end-up with a 31 bit counter?

Sorry, here I did not mean the counter. The 36.7 minutes is the wrap
of the 64-bit product: (cycles * mult) in cyclecounter_cyc2ns(), not
the counter.

At 1GHz, clocks_calc_mult_shift() gives mult = 2^23 and shift = 23,
so cyc2ns() computes (cycles * 2^23) >> 23. The product reaches 2^64
at cycles = 2^41, which is 2^41 ns at 1ns per cycle (~36.7 minutes).
Any deadline further away than that wraps, not only an all-ones CVAL.

> Not sure I get what you mean here. A timer that is sometimes wrong is
> always wrong, so if you think anything needs fixing, please say so.

The bug is that kvm_counter_compute_delta() can return 0 for a timer
that has not expired, because the 64-bit product in cyc2ns() wraps for
a deadline more than ~36.7 minutes away (at 1GHz). 0 is taken for
"expired" by:

- kvm_hrtimer_expire(), which then calls
  kvm_timer_update_irq(vcpu, true, ctx) without looking at
  kvm_timer_pending();
- read_timer_ctl(), which then sets ISTATUS, so the guest sees
  ISTATUS=1 on an unexpired timer;
- kvm_bg_timer_expire() and WFIT, which only wake the vCPU (harmless).

At 1GHz, with an all-ones CVAL, the result is 0 when the counter is
2^41 - 1 (and every 2^41 ticks after that), i.e. for one tick every 36.7
minutes. Any evaluation that lands on it gets it wrong. That is about 1
in 2^41 for an evaluation at a random time. I dismissed it previously,
based on these odds of occurrence.

But the hrtimer recheck is not at a random time. The hrtimer is armed
for the wrapped value, so it fires when a multiple of 2^41 ticks is
left, which is exactly where the result is 0. For example, with
2 * 2^41 + 1000 ticks left, cyc2ns() returns 1000; after 1000 ns there
are 2 * 2^41 ticks left, and the recheck gives 0.

What decides it is the distance left at the recheck, 2 * 2^41 + delta.
A late hrtimer (delta < 0, the usual case) gives just under a period.
The result is 0 only if delta is less than one tick after that point.
That is rare, but much likelier than 1 in 2^41.

This can be fixed with the smallest change that restores the contract
of the function (0 only for an expired timer), such as by the following
diff:

@@ -251,7 +251,13 @@ static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 					 val - now,
 					 timecounter->mask,
 					 &timer_ctx->ns_frac);
-		return ns;
+
+		/*
+		 * 0 means expired. The conversion wraps for a far away
+		 * deadline, which only makes the result too short: the
+		 * callers check again. It must not make it 0.
+		 */
+		return max_t(u64, ns, 1);
 	}
 
 	return 0;

Regards,
Haseeb
