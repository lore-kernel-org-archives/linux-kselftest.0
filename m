Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142030;
	b=PWdFaYhROujTx6fnLk38Zc+Dmv/jVembGSQbfrDZ6q7PqRaGYGIo36BSD5a8dPewvQXT
	 y8lEXwNVib6sYBb7J7VeQKbuo89C8pEBPIgKwuBBluX87cNvH6aaO/iQr4RcYAZ7HLO/I
	 snT7FsZNW+slsNkeJbafffkXFnM6jQXY8CQMBLoOlt09dgLUA6kZw1nopKbNMvyqpgcTf
	 /w/b0N6vRJutNdh5vm7w77QblL8bQSASgexTibgq2GYGmNAgwDA0HP9yidNsG6t4QLB9Y
	 mhAkcLiKnPyuuTFeicsimBpP2CCZSfZl23EzUDiOmjV0OlsGS1hFE8pbG0AvuzLIvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E72R/mGYyNPoiXI/rFiS86WJ82aw17T/9cG18AM2PNM=;
	b=0YOqZzvE67lTiywnSCayMdlTAHJ4Cj8oJiuGkuJ7WQfT94xI/vmz7vu/v1z8sqlTFrJV
	 X0QVl3QyFweBV/z4vqAJlK21ng5IbNpPDJep0TDknkoamd+dzuJ+tyUmsjF/XQEvGp5of
	 B2q/yKCX/td8J4DlhLWbN/HdalwARObv7mEIEE+R0EhjaEgUKB1/Y23VYDT/UG6TVUGk4
	 7I2g4E3B2vU6uLi8h1BTRuuu7KyTMy4sWRaYag7J5vHW+Dgh6pm8LBARJmou9k8hJfcVW
	 qCfa4pAiLMCKvjAVyW0RWUrBZs+9tspUVB6F1eNPp94htSBw43pWoNAkfQuCQJwSafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwFbZcqU;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036C9606ABDB
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 036C9606ABDB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwFbZcqU
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5893828c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142029; x=1796746829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E72R/mGYyNPoiXI/rFiS86WJ82aw17T/9cG18AM2PNM=;
        b=mwFbZcqUs+1XqFYvmiQH/DMNi0jnm7u+pdpFKflMrFDM0xqujXIz18wQ3WEESwp8Rk
         /i2+BjICxE4rziH1CrjESPt5GGg8+QhWTWrKpKoBH7CIJ29nwkmtosYWy+iuNsNk+EiD
         sH00inCu2Peluh3de1Vd/gpvFa0BeQXt7IXWWBAjcgSbdbT8cK+UjcOKjL0HoiZeak1j
         2tMfTmsgld9+8sda4zz9/TMxV5OyD2x/gUwewqr64xz9Gnrm0eJyoLtce2SHBUIwMbme
         uB++cLq8lrMWN5PhxMrxYfJCyyneD62JdC+d1ORX5RbutH3I2Ak2ChDzpy6vAOh2+rUV
         +qog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142029; x=1796746829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E72R/mGYyNPoiXI/rFiS86WJ82aw17T/9cG18AM2PNM=;
        b=vsvsKc1Nxj/UxjhXe/82PFwSpDGiflM0kFg+SRpYy7iIirdYW3CgWyT8tRUWbvRjuj
         VmnXY8lVM7/3rHZj9laMiee78ISw0Dhdkw83UpfYRIZOUMIQl0Xae4iUrHtepI57Jwc8
         aVwEEFimjFxdeR8v7cd+ZaNrJwKaXBOr3DmRf4VcwnnUmjF9/0Ct/vv2I3JonHCH/B0m
         MFLqfwYJ9G+dFpZrwhDmnnvDTpq74vyv5sYvvIWH+oaxAXoxhRBitwRgudXMAv5CH6ju
         Iosp1EgaoHPMtLFtxBo4Z8gDM1PKLCnZS3quxR3X4eCFdXySCSPk4JYb2zWd9fZa8vdj
         aOmA==
X-Forwarded-Encrypted: i=1; AL+hErHtnITLavQf16x+e4XeHZo+ladZqdtAIBYvcMw6XcD3EVVwbAIoI94P5CIa0exLUzjeKwzz1L+66NcMkIEVAEE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aX5ajR4FxpLSM36/58Yplquhg3BOM8WTg7RQTPd8Sg0DLmcLx
	648VgJX38yZ6fnWsoBys5PvtFMqLfasqnZe+KHpNrfkpOdJ4fneXR7xG
X-Gm-Gg: AZFdTZfNVKWrwvozw1H5W5J3LXCXLXr5QjGEWG29EIaV+1PJ9tnqybZzspSR6EYNmiL
	bLYNhE8X97iK0PkW71xgEX0iN2TRPzHAt/qNscK2yOPxhGFS7k6dLiLrY2ouzVR5fYATCqxGopK
	teOC7bKvjDyhmAWtKt4KoxXR4fIlqllcXYztuo6CvlSQFQlFHwHzcr3cnpspjsC+0jJgGBVho3t
	UWX93dQVfitb6225vAamHIFjfk42hDbr3ui3GZySjzINY+ZtaEFFskikRpIRq9V3EKx07YkXlNi
	L0St+XkRyRfARRpTC0NMTaK+nnjtI56cq5y6B1b+0YWY6JvZ0BNo1hRnoAQzEBxpz2CANhFGkOX
	P1jjIqUqPPkhCDsJWkIid+o//rzfG2J267LOZC3Sr60UsPXo3aJuFnFSBQgXQdZWt42T7haHwLv
	KQmbYOC33NOJ153i85WY7uLdxpChRY0rFCzAiFNsXzXAJ4PuJWsHHW0jLpPzD3m97o7mi7mmy3Q
	YAbMu4ShvYcfEOS/2Z4QKbc/3//Lm+OKZXLIqSg8CK2aSygDmWhTWZ508431CKNUHsddFaRGSL9
	dRMYo5hje4vUA9ayVyaRd+S34Mrqe3jVfM8+1mzR0yjqH0oH1eIobk8tyxJwBvhtJOuqP4BP4aL
	489dgV1gsaql2EkH3Kyy614/J5neP
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id 5a478bee46e88-3856c9a302amr25953770eec.2.1796142028422;
        Tue, 01 Dec 2026 08:20:28 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:27 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 16/17] rcutorture: Document how to check SRCU NMI coverage
Date: Wed,  2 Dec 2026 00:18:14 +0800
Message-ID: <20261201161815.1637481-17-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Describe how to enable the guest PMU, run the coverage checker and
confirm that a PMU-off run reports SKIP. The x86 KVM example uses
the separate QEMU CPU-selection fix. The same methodology applies
on arm64 KVM; adjust the QEMU CPU option accordingly.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 Documentation/RCU/torture.rst | 52 +++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/Documentation/RCU/torture.rst b/Documentation/RCU/torture.rst
index 1ad5cc793811..d6fcc900ccab 100644
--- a/Documentation/RCU/torture.rst
+++ b/Documentation/RCU/torture.rst
@@ -304,6 +304,58 @@ the following summary at the end of the run on a 12-CPU system::
     TREE09 ------- 752238 GPs (139.303/s) [rcu: g13075057 f0x0 ] n_max_cbs: 99011
 
 
+Checking NMI coverage
+=====================
+
+NMI-safe SRCU readers can run from the per-CPU perf-counter NMI.  This
+needs a guest PMU because the test uses perf counters to generate NMIs.  The x86 KVM example below requires the
+separate rcutorture fix that honors an explicit QEMU CPU selection.
+Check the saved ``qemu-cmd`` to verify the effective CPU option.
+For example, an ordinary expedited SRCU run can use::
+
+    kvm.sh --configs SRCU-P --cpus 4 --duration 5m \
+        --kconfig 'CONFIG_FORCE_NEED_SRCU_NMI_SAFE=y' \
+        --qemu-args '-cpu host,pmu=on' \
+        --bootargs "rcutorture.reader_flavor=0x2 rcutorture.gp_exp=1 \
+                    rcutorture.nmi_readers=1 rcutorture.nmi_calls=1 \
+                    rcupdate.rcu_normal=0 rcupdate.rcu_normal_after_boot=0 \
+                    srcutree.convert_to_big=0" \
+        --datestamp srcu-exp-nmi-small
+
+Use ``srcutree.convert_to_big=1`` and a fresh ``--datestamp`` for BIG.  ``reader_flavor=0x2`` selects
+full-barrier NMI-safe readers in place of SRCU-P's default FAST_UPDOWN.
+The expedited updater runs in task context.
+
+In addition to the normal result checks, require actual NMI coverage::
+
+    kvm-recheck-nmi.sh \
+        tools/testing/selftests/rcutorture/res/srcu-exp-nmi-small/SRCU-P both
+
+After stopping the NMI producers and the statistics thread and draining
+callbacks, the kernel prints a final ``NMI coverage:`` record.  The checker
+requires exactly one complete record before the same flavor reports
+``End of test: SUCCESS``.  It returns 1 for failure or a missing, invalid
+or duplicate record, including when the kernel predates this record.
+
+``readers`` requires samples of protected objects, ``calls`` requires
+nonzero callback submissions and the same number of completions, and
+``both`` requires both.  All modes reject samples of objects that have
+passed through two or more grace periods.  The checker returns 0 when the
+requested coverage was observed, or 4 when the run succeeded with valid
+statistics but the requested activity was absent.  Use the normal console
+checks for general kernel diagnostics.  See NMI Reader Batch in the
+console log for close-call analysis.
+
+Observe fastpath hits separately.  To check autonomous callback
+progress, observe completion before the cleanup barrier.
+
+For the PMU-off control, rerun kvm.sh with ``-cpu host,pmu=off`` and a
+fresh ``--datestamp``.  If torture reports SUCCESS, expect a zero-count
+summary and SKIP from the coverage checker.
+Check a fresh run's QEMU arguments because
+``kvm-again.sh`` reuses the saved ``qemu-cmd``.
+
+
 Repeated Runs
 =============
 
-- 
2.43.0

