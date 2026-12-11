Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013371;
	b=jzjG1HUXOXqmt1J7iFeqZtMbKDBRm1BSSjYy32/qk0E8V2PSI1XsdxQBjjyev4peW25Z
	 ReUPxD/LiViLD4Gb+PDGxVQucbtGQt8HQsKPHIab/PYs9w4B14GFK3QRfDZRetHNQ6mI3
	 LfX03eggDWxS3GKN8IyxNn3Oviyn4IlmBKWqEzat8w2xzb4RlASuaoDc4UmTyc4AhOhIb
	 BzUzVYg4N5/qE23ZetqdBpSMjBlBagupI2I+ZLPfiEPwzVVnYwI9OZOxzKgkH4Avps8Ja
	 03SBiRgY8viFAJzxZ7EYXrcOO7jJzSeHDngdfm9NDH9l4RzooXo9f4YpdeGnvOty53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
	b=E5nWIiUVEhLdlFq8PKCw1x1hnbUP9ylxa69mvmhB4sAW45W9FrXogo0ASqV69jM/3UCG
	 2i4znFZKU1PjnngfaDzK2gVWWJLpLlcESwzWr20MCs499asjfFCQnD9GszJiccYvBzmXA
	 eCKhyRfSuyUD3bvshWXYOgZwMHo7xyhy12kI2OAniZD5M+Sr1R+gXkJfBmW9ahW0EcLEe
	 quKPrUpz6KWLknloWjLCLREkfcjLTxHERPs9XZL1laFN7WM0oplvAqyWQZAIHoTGrgHPi
	 Lw1NRzfUHnzWVZ2FwkzSfZttHzNuyPa59ijkQVwK10P6kyn3vIth+ov3L+91MD09q4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AzippkJF;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCFD606A6BE
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCFD606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AzippkJF
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5727b04b81eso1040860b6e.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013370; x=1797618170; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
        b=AzippkJF8vUwgxsVqMsGqMFLXXZbEFVQ4StbhsKVpVrlaV67XPH/elLSvco6OjNkbK
         tL/gJfW1NR5YRhUoykKTs28d/rAFV/66+Qa1m9or1OYFi8Ubnt70Fps7sMW7ofIwcZYL
         0PRTVH8PpFz4UPIL4dt1rcSW5S5CLHHU0fUPzU3McV071ewfdIUtvZAiXGKNFyMZR1L0
         iM5r/12qRGe/I8XrtOEKf3MPIUkuAJMltvkB7nRXcS7A01ZBwATORv1EJO5G+YU8xZuS
         yI5F5ohJBTMDE+TnHdu2CEKK+ZKNDvi5ODzM8/5XNynoayYUdOJ0aqvN1B3hcGpQPjIK
         dofw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013370; x=1797618170;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
        b=eVqZQ2cbAP3MtmX33HZ95oc1ZOvEp2ibiFWpTTKzjCPYVoPHM3V3f5hZw90MFXPMIB
         3L1VymaR9i0Wxt8DZTRvBQRo26UO9HaYaZ727sHQF3m+j7H0gBalJ4zRi2L5NLwWp46S
         Hh8D4IAjVjwYiFKPSVPfSKzr/udYxEBfRW8lueee0HkL2JtTNIRyI9ZOPru39dhVCV4G
         1/KOFDGDoNJfmG9bg/F004O09maKgEMMayorosNVtXAYOmoF+NTATxM+XFYc52WRZ8aF
         gnBTqjzeY3ZfZT2+a4qvZfs2D/Cvd1dQZMTL3h+zBXtTYp3wDntgbgEizY8PzdcG3QyN
         jqkw==
X-Forwarded-Encrypted: i=1; AL+hErHsilbBVp02plm0gJ2yah3dXzqgnWNbj7idCB5D5oQEgYYYaN91OwCzjp7MA0JruK5/z0miC2DxmVRqu/jAKLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OfRmLUJMBXmU6YS/PgeikcaYvYWSnVT0qYkinwtvgZjV1SrGW
	TMktJp8IDvKCI7g3SA+epQmF0el1zd0Pfjpq3L2i/ciejEO2n+fDsTxHkRRPM6CcfvYbq2kh5pX
	ZNp+rOtCjkJzW0TU00oWcXgRrsw==
X-Received: from ilbej8-n2.prod.google.com ([2002:a05:6e02:4e08:20b0:53e:21cf:3e01])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c16c:b0:564:48f3:dfa8 with SMTP id 5614622812f47-57fc6272cb3mr3994386b6e.11.1797013370003;
 Fri, 11 Dec 2026 10:22:50 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:17 +0000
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
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-11-coltonlewis@google.com>
Subject: [PATCH v11 10/31] perf: arm_pmuv3: Expose number of general-purpose
 counters in sysfs
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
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
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Expose the number of general-purpose event counters implemented by each
ARMv8 PMUv3 instance at
/sys/bus/event_source/devices/<pmu>/caps/num_counters.

This allows userspace (such as VMMs configuring
KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS for a Partitioned PMU on
heterogeneous systems) to query the maximum number of general-purpose
counters for a specific PMU without reading PMCR_EL0.N directly from
EL0.

Suggested-by: James Clark <james.clark@linaro.org>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 667ce27d2347c..1676f13cc7c38 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -457,12 +457,26 @@ static ssize_t branches_show(struct device *dev,
 
 static DEVICE_ATTR_RO(branches);
 
+static ssize_t num_counters_show(struct device *dev,
+				 struct device_attribute *attr, char *page)
+{
+	struct pmu *pmu = dev_get_drvdata(dev);
+	struct arm_pmu *cpu_pmu = container_of(pmu, struct arm_pmu, pmu);
+	int nr_cntrs = bitmap_weight(cpu_pmu->cntr_mask,
+				     ARMV8_PMU_MAX_GENERAL_COUNTERS);
+
+	return sysfs_emit(page, "%d\n", nr_cntrs);
+}
+
+static DEVICE_ATTR_RO(num_counters);
+
 static struct attribute *armv8_pmuv3_caps_attrs[] = {
 	&dev_attr_branches.attr,
 	&dev_attr_slots.attr,
 	&dev_attr_bus_slots.attr,
 	&dev_attr_bus_width.attr,
 	&dev_attr_threshold_max.attr,
+	&dev_attr_num_counters.attr,
 	NULL,
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

