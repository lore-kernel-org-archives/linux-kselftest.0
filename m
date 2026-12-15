Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374011;
	b=x2Y8OX84HCt683yQVSnNfDWUwNwdkZArxG/IvkirN878kps60Y9ag6VkMOp2lo0y+hlh
	 OvNs8qsKxAaK1Q5ViAMojkmBgKQQP8K6jQSp6KTDE3BzCwYahjc0KMIW4rxRcNFkieE2B
	 qjeK0mdimFnf2t5nPCFaXZVT5oBR4XrBqI/kSJqbXFpfYjQ3tnRCzwUrpZ1JShYbmN79Q
	 MJeRdgWDEVaLAUKh71p2cTpmcFtxt5i4h75KMaoiRRQKUvXyufU41WCX9Vg3fMcdiuXYi
	 DFb/lefDZfIU2uZMnczcoWhArLOboVw5+R5RAweLx+86l4nQy+hEBiGqfxGpHJrY4Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
	b=hECSIjPoa1JdrfvetF9OTug3L9m4Noy7H9SvGT6z9VSx0p9S7wGFh/2rMw6pPIBxyEcV
	 l8RgALp1Rhxn6Mo3bl7vtb6A7wbF0mFEygSWKkYtgbmt/xqmH20kYQhNARHd6Ae7yeJVN
	 81xNMchA72l4VlLvmoIzwSkFQo8CHQIAjAUs5tap/6ClTsbFOQ6ktOjgkj6es65oX0AW8
	 vMlh4nTn0eFTAWCBUdgEdASlpWAvYuAn/Nh7kme2XkjDxw1tND0AV2nWfBEVBj9fOYC8b
	 grs5XIqg0NrNu3zxMZcSVw0tZHdLpqwHtEQgnsloi/7pXqc1ACg2ooUipdFv51NE/uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M7cpEKP8;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A00B606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 22:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A00B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M7cpEKP8
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b37620eb73so1387897b6e.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 14:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374010; x=1797978810; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=M7cpEKP85Ip+oHvA8OlsIT/yFFKrhyOwOCQULMq9OzrT0cSuCEe3iFhajpntXd1V19
         ObmSgw4jv66DQn1gLjt+0KiWWCu+oIAqR5mxmFXVynmUrAJbPbGxeSB+Eq0I9LBegmEI
         RxRyd2ynWfB18HSw6nmDc8L4LG8C3fkBBlhu5IB7nH+s9RuzlHbEYekmDq5FSyQVnl7j
         jKLGiZcC/N548lWR+BzrA7kScl4C4wtrp7T1YzbxONDtNn7+8zjO2b2fXy8PBiHHLH5o
         efGgcy9sedKFK9J6s9sQS4IeU0Pp1x/PgDktsyDDRWSyhAHJ3iBToy436CEW+GofMzUK
         PvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374010; x=1797978810;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=MeGfUTMqGPhWVBZ6IMjN/qodwwA7XdRuFLH3pOjCqlFFyJ0qdAWozY16k4BZFf+Dzh
         QQb0gdHm2AS594e9z5z4Dtkz3skyiyo6WQyi6vJd0SjnBeHiaFh3Bo6sq5UhsHXB+Mwj
         TKxrfXDnbSbza68P3DxkHMRy46dP3/X0PzbXRmUjkqGmku6snZSE4uXyxSYECVfDvbRY
         +m71BWNslrKj2aHaOYUVOXh0nTDgdnGyv5JVLsq8BRLaIY+PSvExAsAn9YYKkuf6pd73
         Xp9n6wCd+4X9B0eyYClBZ9UzrAj7MXLNhNAqHdscdqTJ+5rOKmXgzYseFoBukvNbCP1g
         S6ig==
X-Forwarded-Encrypted: i=1; AL+hErELnk3Z+iesQpepg2OVuUOoZjVl+vCYN6Tg8ruNo5GvfZ/hEBwztt/YJ3623C3FDABXhZCKXVkBTaZQqIpZz0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7hgfOLaZvftG+GnzB77MFKXEn+e10OF4hRTHPr0Enu8qv8v0X
	5p6uXJyw5ov+fQy2mMuAltK/iynFQame8EyQ1JM6z3DuJtkADuJiTJEfx3aklLYtk5SZclTb+8E
	NO5b6t94RHD9kjvSr2KYs7cF7ng==
X-Received: from iloo16-n2.prod.google.com ([2002:a05:6e02:6110:20b0:550:139c:f3a2])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55d8:10b0:709:f34e:e466 with SMTP id 006d021491bc7-71f6e9ce4admr449846eaf.88.1797374009723;
 Tue, 15 Dec 2026 14:33:29 -0800 (PST)
Date: Tue, 15 Dec 2026 22:33:29 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215223329.2819879-1-coltonlewis@google.com>
Subject: Re: [PATCH v11 00/31] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I see Sashiko got a pickiness upgrade. I went through its v11 findings
and found several real fixes for v12, including FEAT_PMUv3_ICNTR
isolation, downgraded guest PMUVer trapping, ACPI hotplug cpumask
handling, perf ctx_time_freeze, dynamic HDFGWTR trapping for untrapped
PMINTEN/PMCR_EL0 with pending overflows, and hot-path overhead
reductions. The FGT indirect-access and HPMD warnings are false
positives, and the emulated PMU HCCD reload item is pre-existing.

I will queue these fixes for v12.

-- Colton
