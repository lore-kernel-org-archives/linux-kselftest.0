Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322845;
	b=FxqzwqvyCVgtvDBeOQvuOGnl1poR5xYQ6MqmZT3+tL0r3vGJlg2Tsprj+Q6F0BzW/VZP
	 OEfEva6Os16A0tT4hGiih7eoOMvGGCuAV/JcdOf7KgX17OAQ02KPcGOSZm8AwzTEXgfBR
	 E1ev3BDmLTUKrUGxjc0O3RpIcwdNdw8BR3O+kqID4U7ij/2QyKiC/7SOc9ssnEQBfgmNN
	 t/KqWr8czvogqE5yM7i5sImnvODJuPyR1wPEQ3vB3pgOLV6UTppzuRK0GYP1YGLyoovkn
	 ifP7xwJR10FY1IcyDAcrCrPjkjBYa+I96HrHkQt08kPVpEs0QadK1ydqvkQqS6RAVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
	b=oHGB7vx7fUInn/RmwLXJca8UTsOx6mm+QPh689Qum4rw0J+stLp6Wc+3R5bcYt1Jp1iR
	 ETCbh5/ACVMf79FunVNRa+a6yqSIyrz8OX1uPnvyxE153NspikeNz4yhsp2eNXbhLZG+7
	 1EGbS2riqntPaq2TglQxzUaJxA5pCJEurDovBbvu8ubt/060FRF2eyvRoyC0E+2JTYBSc
	 4zhWnsemKvSd7VaHIFehf4CvV9uq6H+J5FX3Ra8DCUD0eguNqBr3trqqrUC95whdZ89KB
	 o/J8plyodaOXBUdcN/4oi9BAtou13A9SLLWoda0h9aVn6dnG5ecbIBHuFKYJeC9mNNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QrmgD8dL;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4EE606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 18:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4EE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QrmgD8dL
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86313f7f4faso215682a34.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 10:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322844; x=1796927644; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=QrmgD8dLL8Fl1nuD4591NJWi+CHp0pDIHb+7W3txCTYLaXEm8hL2sicUl7hDT2g4qx
         lvQlBTE/OQSPx0UFst5muOO8Q1qK5zk3eyUmOZNEKn55XEeMKqREu8efmlFr2tXNkeb1
         lvhALg+OkYCbqPOwaOq86qMkSxCVPDnzBcLuoM3fOa2Vh5v5e1M6+aHOe8f1VUARfWuV
         VK7RMmNveD/ydQHT4teA0kdPxEb9Doct4/sCKmeysTn3XxBA1G/jLh9JgDvRDwJaJ7W8
         /nh1JrHb6RFgt+ktxuM81YPIYumQRu2Dv11pvTQ+JuLn2y5cS5lm/0nJXvwCBO4F2VsB
         6hUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322844; x=1796927644;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=kSV7wJIB+5v5GrSU6dhUYKr0hWDFMF1AsE1vwd2X405x76vahaDCQ/gc/YHdKxXJgI
         /qwF3oeSZoxUEeNtau0SSPe0p3+IuZtC0vcO0RyD3kt5ZnDMdNBqX4TUrAVm4DXj6fRQ
         gsSd9ZWbc8iLmRlwwjFHNEUqgusYcaV2ZOi3JgSby28IHN8AUq1eC5f0QGolHWSrWgrf
         XwfcV8HJKm9zHQiSIOUjurhvcIi2T4UbdY7pOJ3oieEUQuL+Q3vZ0G7UdDx5BRJ8hP1s
         /Oda5rNrFCcpUTRmeFtoq2imloOzTwKm5th6OV6vWNxsYyAMD9t2A2Xua+gYj9RLWZWx
         S9cQ==
X-Forwarded-Encrypted: i=1; AL+hErHhJQrBehT5oAb3rbBSXBrecTWIdNs9UYVBpoVVESJ7RW9KY2p/GzpWfTEHMGPJ7/56RJmAR/FpcDFauzA9w5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sl2PiKdPm8bIzO7gx13pFyofI3W0bJhLd11P0yELDwlzE8WcP
	2pMPiBLK8sQ80Ueu03as/zaI9INy6LeYwYqcJmkRXm/J/uMmcWTNhuop8paPSTW43gI1sddb7Kq
	U4HVYarFzQVFqpA2+3mt8mfVyXg==
X-Received: from ioop20.prod.google.com ([2002:a05:6602:2594:b0:9e9:db36:fd4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55da:10b0:71a:f794:49c2 with SMTP id 006d021491bc7-71b39501d54mr26992739eaf.55.1796322843995;
 Thu, 03 Dec 2026 10:34:03 -0800 (PST)
Date: Thu,  3 Dec 2026 18:34:03 +0000
In-Reply-To: <aw9rQfH3OEoPPKMg@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-13-coltonlewis@google.com> <aw9rQfH3OEoPPKMg@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183403.2143499-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 12/33] KVM: arm64: Set up FGT for Partitioned PMU
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> On Thu, Nov 19, 2026 at 06:51:54PM +0000, Colton Lewis wrote:
>> +		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set & ~hdfgrtr_masks.res0;
>
> There's no reason to use the RES0 mask. If one of the FGT bits you set
> depends on a feature that's not present in hardware then it's up to
> *hardware* to ignore the value.

Good point. I'll drop that masking here.
