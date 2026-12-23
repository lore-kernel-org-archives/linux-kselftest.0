Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997272;
	b=5LmOaIKGIQnunaF2kgX1uvAnNYrXIkG7e7rFM1vg5ejJTy1LyfVgvzGIvAXRJ/T970yW
	 dzeW2DSmMtk2AQ77QGiejRw+tiX2O+a+ho8Gh8G07E/v3t6pRY/RU9D5ERwF+cdigeyqp
	 QSJ/O/iowPP2hPC+k9LJf8BeuqseHJBpoYVCNTxvbxprnhlitlfLALJ53FxH+rMSeRRkV
	 zz98BW/XcxkB7jvd890Tz41whbMRZ2kgiG8DIesmWtMIbBMRAUAfiJJRp/epdnjOqek7+
	 +WPAf9vuazq6FALU8pJQMXXtBzgDaCq5+i6CgUr9fxkcCEi/0iKAsCDkKimjfuWwsAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
	b=ikxuNe1uyEfla2xsIGY6oQIvAGLG51RzJCHf5DNhXJTUUp8LC8fHkCqEC5oi8nJTW3ea
	 eK11rxwMn+i9hc0l8xajURkNiJ3jkv+m+hu/gS2cVOuafjbPIjANkqLOxYrxKUsD7RuuR
	 V2cg/qe5EpSmiWB/Chht8TZ+iOSfsqO0PQOXhDkD8QUN3TGm2UBtcXRzeO+TOmFzdsmcq
	 tNRsWLjwBX/TehsnuJIl9p2KanT+9hcGF9NUQbAzdOugqbYaqSYoLMbBRqCHxHwAti0gu
	 7RJajbKwngKeil/Rv1ALhGbeREzrFemLn/fmYZbYg0bslAcWW4PFJhKRpRjz/4nzSsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hmJk4cRJ;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57E0606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57E0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hmJk4cRJ
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so627948b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997271; x=1798602071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
        b=hmJk4cRJ3h76AUxgsqZwO9xPos/t9/kO7dbdDinTAtnLlkstt/g0rQ5VZcRJ10tBoY
         HFVhpBFxJSBlNpVchZ4DnlzOkrLJcTgt9ljIMdffMGXu0of4YAhK77mlBPo2l3j1vnAR
         Jpo9uE2kXgY1rk0IfNbYMLuajNe/topttsoAZl+WYUJrF0UpBRed6fUBaCCM1yFaPFP5
         0Z8+j92D6YW1QBxTwQaLYGknyCCVCL/ntPna55k+knPw0ZyMoUpezNqA6mbwuDavJTs0
         87uxa9iKuYPggpSwNglEk2a74UfZUmqfYqB37JJszbJ3j/wY8ICXJSvFjNCghHrYovJg
         q/5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997271; x=1798602071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
        b=1oiLQ213xWsZCiMXqbL3BTOQqLTN91ZXj/zuuIexqRLRdhALq+hpB2cPd0rM72KTAw
         VpgQQNJ1fvEP9Mv9FLZYbnAImVCi36x59KgtUK8/znR50plmLgzIa+kKHxGZ0gGgqWG+
         Z//jYV87mUErS5G7ILv+a9ZdW0yYpCNBgKMlQNnasxF1MN447fq10/6bY4Iu4Q+PMQws
         AY32IBHRgzSdBnl9y1CJUM70k9miGKjwlAgBz7oSxEwniK9KljE36WLQllvjPib9EYvT
         WkY0y0C3aF8C+Jzsv7wb2YvxCIEqxRmjUZtENluOdYlqga8+b3oapZMRzxs2lMyzs3T5
         sKWA==
X-Forwarded-Encrypted: i=1; AL+hErFbJI5BK1yhkyV1XkyjG7hCpbOhqQAjpIkT129jJiZBXHCbS1VsjrckXLfQtrgASL83Krfj9Tq0LPdHgZUeLUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuiT2LLzdFXUls7RyY4srO/FF71nUOrNpkcycG976b8M29G4Md
	HOQBNdZEIlX9x8e67xtBv61wo6MFbBB/Wbs4wD5PMaLeO+W/2oZ+cnq5QJmv17HEbvY=
X-Gm-Gg: AZFdTZfhNVqvNSoB7KL8Pf42VaPN8L9v0LtO3/nHdqV5sz15kD6JfIt3Ha7tL3xQGPC
	3/88yuTQfmu3bHmhkD1MA8ln/AmSYfcqljw6C37V+pVcnjpznORSYcxcHeMxliXw0bnORNsWEx6
	oPZQXBBVjW0PseBfp0yBhf6i7RRnSExrjQIhG9ez9pwzPE0mxLyKu+2EjQ3VRRdV/vBmcXeqdOy
	gMnHhvMW/mrm/G4SrsrzKGCaJhYCGDm9Drsalo59+EprzxcuwjNpkRuIbxivfVqHICvE4rspO0Y
	F9+GaXHP9XgPRa1BrDKkSa0PHNsT4VLYPAt/D+JyyjfGB20kZUBTifr1SMCIXztP/EUuPim0sE2
	GZUalJiukARa/DXtQIbenz05Wo0sQcVBLK4/K1Vjb6iRO92orY+co5l3IwwKNsjQCFuERjFb/0J
	9XABb6UHw2GWD6X9/5dyTOc5wevPcz9Mm0hv4HKSZN+3KzbgqO7CyFdTxIvDvf/Gz07HzSBvPvK
	/MfLrrNwWNbHicuPnP2/FPTGwlXWi4Yk+chbmzeDojg3NGQzz0bBj0d82K1lRfwVfV1Uc+cBySf
	DHfJvmALcZFdiIBN9zqUbV+GYY6gI74jVxPlAl9Fm3vCAkAmiZao2aGb4/XRU49NG/JtxePfarS
	6/jp/BlEzj/Or
X-Received: by 2002:a05:6a00:22c5:b0:8f2:3b60:ff71 with SMTP id d2e1a72fcca58-8f274d80b04mr3933177b3a.19.1797997270976;
        Tue, 22 Dec 2026 19:41:10 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:10 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 10/25] arm_mpam: Use the smallest internal PARTID count in each scope
Date: Wed, 23 Dec 2026 11:39:05 +0800
Message-Id: <20261223033920.69380-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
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

MSCs in a scope can have different internal PARTID capacities. An entry
must exist on every member that uses it, so the smallest table sets the
usable range.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 35 ++++++++++++++++++++++++++++++---
 drivers/resctrl/mpam_internal.h |  2 ++
 2 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index c94dfcc98..bf62b5cb2 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2881,6 +2881,24 @@ static struct mpam_component *mpam_partid_scope_root(struct mpam_component *comp
 	return comp;
 }
 
+static void mpam_limit_partid_scope(struct mpam_component *comp)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_msc_ris *ris;
+	struct mpam_vmsc *vmsc;
+
+	/*
+	 * The driver assigns one internal PARTID (physical) index across
+	 * all MSCs in the scope. Each member needs to support that index.
+	 * A direct-index or unprobed RIS in any member rules out policies
+	 * on this scope.
+	 */
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list)
+		list_for_each_entry(ris, &vmsc->ris, vmsc_list)
+			scope->scope_nr_intpartids =
+				min(scope->scope_nr_intpartids, ris->nr_intpartids);
+}
+
 /*
  * MPAMCFG_INTPARTID is shared by the narrowing RIS in an MSC. If a
  * component uses more than one MSC, its mapping must agree in all of them.
@@ -2895,9 +2913,12 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 
 	lockdep_assert_held(&mpam_list_lock);
 
-	list_for_each_entry(class, classes, classes_list)
-		list_for_each_entry(comp, &class->components, class_list)
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
 			comp->partid_scope = comp;
+			comp->scope_nr_intpartids = U32_MAX;
+		}
+	}
 
 	list_for_each_entry(msc, mscs, all_msc_list) {
 		struct mpam_component *scope = NULL;
@@ -2915,9 +2936,17 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 		}
 	}
 
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			comp->partid_scope = mpam_partid_scope_root(comp);
+			mpam_limit_partid_scope(comp);
+		}
+	}
+
 	list_for_each_entry(class, classes, classes_list)
 		list_for_each_entry(comp, &class->components, class_list)
-			comp->partid_scope = mpam_partid_scope_root(comp);
+			if (comp->scope_nr_intpartids == U32_MAX)
+				comp->scope_nr_intpartids = 0;
 }
 
 static char *mpam_errcode_names[16] = {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 53de5d3ba..8bfc67997 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -379,6 +379,8 @@ struct mpam_component {
 
 	/* Representative of components coupled by PARTID narrowing. */
 	struct mpam_component	*partid_scope;
+	/* Valid on the scope representative. Zero if narrowing is unusable. */
+	u32			scope_nr_intpartids;
 
 	cpumask_t		affinity;
 
-- 
2.39.2 (Apple Git-143)

