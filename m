Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870573;
	b=1It136vc4Ax390uaxh6CU9ULS8BYn3WRAQGQ7SXtJjtWkyCX5jyCYEhhLv7OPuC8uLlR
	 PxBbfBPnjugfldTIPoGgrw2dDV5KN7Y9fPHGMi6kIeXVxNtZjDMLzQZXT0JjO7AvUlDkE
	 9Ty9TyVoIxm5BfUvKi79zMqsLwF6CGWc6cjgODhTCONerit2R1igEaT9E1rj5Ms3HW78s
	 95Vm4XdVeEI2WmhK5vF5iHFNXOiSGAY4xHFYhcXGWBFC/ObnUtc0/PRHMNwQcpkobGfoH
	 Me0n6Ci3IVUz1+uxoIXU6CyXQ/bEIJYZHQRU9rZec+DnsDCfcC08Xuk3UgtGdUYo2Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
	b=LbTsmJNEsX1K4S7DAyJpdxn1neOYy1r3bZnnXkVoWI6BqeqmDPsecbKEG0zWwBBYn5r1
	 VNF3DWgXFGp14kRw0oYyiR4W7VDRiVZUJedimgZYvnzuBIYTHulVizmJ9AA1JEDbnHEii
	 z7psrnwlVbjv2OxgqgWpfUnibhtZD+mEq7v56LjsRjjWZBoONWDcBX4GYrswODmRIJ7ID
	 dS4JT9agX7yBMdeZ3ITznwVE4TQpXVcsGmBkXt1fspNmFGv2LOW3EBGmWmfkDYOQNHpRK
	 QU/5TdBdzYisjzLxlrlVEE/fWS8Qfm8lCx2/WJ8ms4qvk6dgbqvjCyymsIieuTGFlYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZhvn8Aj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413ED606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 02:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZhvn8Aj
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so2802275e9.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 18:42:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796870571; cv=none;
        d=google.com; s=arc-20260327;
        b=CGpU3+ik/w+ek6/OmRaqEQCAkfrs9BUlSEsSVZ/D8G+l9Sf4cosd2WTH7+J/x76fPD
         i/2+MDfQkLRAt10CwXjDBgWmFlLfCm1oREU5RoZoYHSKhxFUE6eDDpTCyExGp6//45cv
         B96p32g5RhBqA30OCP1VtT81LMPHq1F21RU66n9r0XdcUrquTLU9BnPHHBrn7B08AD9z
         zJXVbhV0zqIk6GkZJo9JbKW5iLpB+Zg4zZenGofEfc8HGPvkZ5u5VM98EcW8eIPQGx2z
         pyt4lSnLHgfKL2TLGbZKCSEqni9uuk/V3uXH8RFvU55HW73Apydivky+VIWY02Fvgm/q
         R7qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
        fh=8NSkBnXA3vQjvb/iZaLLMzQiqJCInnqy+2gS0x6oX0s=;
        b=dJROqxc+ddn62peI0YSdw2WTIDQgU/yQG/SuErpeeVji+KLlNnd343wdAiRjLJ5QR6
         19LYvEEVpArPeztSghfCHXf3497kPYFEsRnjd0rfkw5KUeA2M1gLWdnosqwiy1iiL0cs
         JOzYppA754fXMisdFItizf9dfeMDBax6iXGC1A7ltbRJDcCJHRwDIV810K9QkLPzwGvX
         4N5WYCsENGFerYfZxpm+mcXQ6GEFbjbmA0hQyKQxKYXzp2/Z4wOYOoKzsLZd07S+vtpb
         l+s6heKBVwXiEC7GiY+BP7TJ2nrYKHaAl5vneLBnoGnicMKzX3a1hUo0eaehXUlSFGPR
         OylA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870571; x=1797475371; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
        b=DZhvn8AjjVKFNThbLHsBCxJAx9m83okey/e2rYg8wE79w/5AobTfybJG8wn+9+La7Z
         0FBsJl9ZI6WEj8g365s2TSkzMFo+4BScSeYFdo0jFu2ugiKR2vD+j1MksmTNxSDTFtn4
         QETEpjoI/RBq8GIU7Uoyu3U8+eWyFF1S8QLJXKujgNazxC8m+JvoVzQR1jay+rmuspPO
         H5BY8DicgZhDGeZi2VXwLaupEtE1UPPvnDZx+befZvmMPgsXy3AEapjEuUAI9uAmOe0m
         8s9/AZC2mVHB3LVZ//d2sR46egR4nhJLn2kkpPBQ5ik4iuj4mTaEekI8xCaa7KkaZtiH
         Uxxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870571; x=1797475371;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
        b=JRedsbdU1vawECWCI/k2IE2znFZzIgZ06Re8K3COCnX++lX/26UQMUcyNtKuZ9rCWW
         myAMc2Meke22oMxNpjIlLEcSgCfxP1gsKXJVAWLKXk3QOUHwr4CCDumGeIGMh0Uzfyk9
         DUD4QAV1gfB/Cjn/qhhCvJt3NPQck+tsefQPIsGFVkzQDHAVM3XYPHjppWhUdmk9KcLi
         tpUS9f4obJXrJgMsn4aB9feThnA4Piudx0Naba+GrPxrQW/lWdiWJFl2CXP18kCjOoLn
         bqOdEDAtl3+2n6dd3/7Rrlg0+hd9YdBbR3DzZCh5eoB01Oifh2/hi9PqUpDW//4HM23n
         Z7Yg==
X-Forwarded-Encrypted: i=1; AL+hErEmuwJvradsv4KEQFkRCkhJNUUbe1YiWwhimOlUsBmJcpNmqbUjKNzN2fllPrhucbFfQYm7MdIvgWzcFXoC8Rw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pp5E1i1Dls6W2dkZ2BBGertkgfbdfQFYqreje1daHl9ZVOyZQ
	Peb60opE+Tr4Ond4GeJiVmgFYZ9t/Ba8G1lwDEEWk5o9LKbI2NyKnW0HAbjxoXjNag1EUb3nwI3
	/Wkn2dImdz/089svCO49fFMvPbxltbGo=
X-Gm-Gg: AZFdTZeo8UT0rJZvTT1jEZFDpCHwKJWs283VMtnGYQ+wPVe4zK4GrxOsDQHzTOpW2RF
	iLmX4M8k9aRNI7HU6ffyqqmfe3TN/eAGrPxchGuo0Lj96PXCUC5RWmiVlLjPei099TvlHrfAMQ0
	Z3z8kARA67CKVwDqpekFUnOFHvN7FWN493IbeHpPk1eNs1MY0FhIN5UOImD1v56kEkkQw+vUtb0
	32RNCXSU7AyFwwFCOW8BJ4YvNRuaqwZlOgVLKHf0KLPyzN4ig7KVNqrw/VvExS2PUE11v2U2KzV
	wuqlMvILakhvljcjoi5q7Ba0w/B0bIMDAoeOCgwuJL3EyvJYh1xTg6YBxHSRH/BPX51HSQcQ8Z9
	3IoASRnZSfIEqKQIoHg3fGPMbOZG9EhA0VPOV32sL6KIX8L9uoPsoI/5YqXKRPjbARmy0chS9s8
	0vl/S9PAXbVy3QRFKHXO62q7n1wmJWM4z8K89KxvbJAMkCcjHuAT6KX8ZK3lGhijI7yR76oRo5m
	/k=
X-Received: by 2002:a05:600c:5493:b0:4a1:c27d:e1a8 with SMTP id
 5b1f17b1804b1-4bc19d6cd65mr19618575e9.10.1796870571431; Wed, 09 Dec 2026
 18:42:51 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com> <aa76878301c5feb8ea0cdd2c6d0a6c3d7bb9db56.camel@infradead.org>
In-Reply-To: <aa76878301c5feb8ea0cdd2c6d0a6c3d7bb9db56.camel@infradead.org>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Thu, 10 Dec 2026 10:42:40 +0800
X-Gm-Features: Aa3M54qGNy2XxYrcB4D0Oiwe6NUDJbdVxo_Pn5ae3EcmQlUxCzqz6wYjtY-eXjg
Message-ID: <CAN_Opa9Go8x+e3X3ctV5ipkpwdFSfifcfjOtjd2-VCdT7SBbrw@mail.gmail.com>
Subject: Re: [PATCH 00/17] srcu: Try idle expedited GPs in the caller
To: David Woodhouse <dwmw2@infradead.org>
Cc: paulmck@kernel.org, rcu@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>, jiangshanlai@gmail.com, josh@joshtriplett.org, 
	work@onurozkan.dev, rostedt@goodmis.org, mathieu.desnoyers@efficios.com, 
	dave@stgolabs.net, jfern@kernel.org, frederic@kernel.org, 
	neeraj.upadhyay@kernel.org, boqun@kernel.org, urezki@gmail.com, 
	qiang.zhang@linux.dev, puranjay@kernel.org, shuah@kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:21=E2=80=AFAM David Woodhouse <dwmw2@infradead.org=
> wrote:
>
> On Wed, 2026-12-02 at 00:17 +0800, Kunwu Chan wrote:
> > David Woodhouse asked for the reader-free fastpath to also be used
> > from synchronize_srcu_expedited(). On eligible idle Tree SRCU domains
> > with full-barrier readers, this series tries to finish an expedited
> > grace period in the caller: when both ordered reader scans pass, the
> > caller avoids queueing its completion callback,
> > sleeping and being woken by the worker.
> >
> > The attempt uses the normal grace-period completion path and
> > preserves the guarantee that a cookie obtained before
> > synchronize_srcu_expedited() polls complete after it
> > returns.
> >
> > Preemption is disabled before either mutex is taken and held
> > across both. If either scan misses after the grace period starts,
> > irq_work is queued before the mutexes are released so the worker can
> > continue that grace period while the caller falls back to the normal
> > synchronous wait.
> >
> > In nested x86 KVM tests with the vCPU stopped and no bus
> > registration, memslot move p50 fell from 8.95 to 5.15 and from 12.58
> > to 4.77 us in two paired groups. Immediately after MMIO eventfd
> > registration, the first wait always entered with a grace period
> > already in flight and used the worker, so p50 stayed near 19.6 ms;
> > the second wait completed in the caller in under a microsecond.
> >
> > With one sleep between calls, single-writer expedited API p50 fell
> > from 17.2 to 3.0 us on four-vCPU x86 RT BIG and from 24.1 to 5.8 us on
> > 32-vCPU arm64 RT BIG. With two arm64 writers, p50 stayed near 39 us,
> > and the x86 RT SMALL two-writer p99 rose in two of three pairs and
> > fell in the third.
> >
> > In an unbroken FIFO loop, the first sequence-maintenance fallback
> > keeps later calls on the worker: the fallback callback wakes the
> > writer before the worker drops the callback count, so the callback
> > queue never looks empty. A sleep between calls drains the count and
> > restores caller completion.
> >
> > Patches 1-4 prepare, implement and tune the caller path.
> > Patches 5-11 add parser selftests, report completed writer waits
> > and add optional expedited wait bursts.
> > Patches 12-17 print one final NMI coverage record after the
> > producers stop and callbacks drain, check it and document the workload.
> >
> > A successful run without the requested NMI activity reports SKIP,
> > and a missing or invalid final record reports FAIL.
> >
> > Tested on x86-64 and arm64 KVM. The base and every patch built with
> > W=3D1 in ordinary and PREEMPT_RT configurations (36 x86 builds, plus
> > the arm64 base and tip).
> >
> > All 43 x86 KVM runs met their expected results:
> > SMALL and BIG exercised NMI readers and callbacks, both
> > PMU-off runs reported SKIP, and 60-second hotplug runs matched
> > NMI callback counts.
> >
> > Directed trace runs covered caller completion and both forced scan
> > misses, with the worker finishing the original
> > grace period before the caller queued its fallback in both cases.
> > Two arm64 RT runs converted SMALL to BIG at runtime. Eight LKMM litmus
> > cases gave the expected results, and the writer-progress and NMI
> > shell suites passed 33 and 31 cases under mawk, gawk and BusyBox awk.
> > The documented x86 kvm.sh recipe needs the separate QEMU CPU-selection
> > fix; the guest tests set the CPU option directly.
>
> Thanks for tackling this! If I recall correctly, this was intended to
> help with the problem Sean was dealing with in
> https://lore.kernel.org/all/20260309193059.2244645-1-seanjc@google.com/
> although at this point I can't quite reconnect the dots to explain how.
>
> Or maybe I'm misremembering...
>
> I asked my friend but it said something about poll cookie guarantees
> that I didn't understand so I'll ask it again in the morning when
> there's coffee.

Hi David,

Yep, you remembered right. You mentioned the fast path in the MMU
notifier thread [1] and again in the Atomic SRCU thread [2].

Thanks,
Kunwu

[1] https://lore.kernel.org/all/8cd4aa65b1b499d4c614aa4cba445b6aeb89acf7.ca=
mel@infradead.org/
[2] https://lore.kernel.org/all/d622a6ed07845e5b7c5ab87446ff8b622b4b80eb.ca=
mel@infradead.org/
