Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701934;
	b=4fYNlnf4/zMJcw0u6RV/QGpMlgbYF+hy3dZ2sZZDx+u/ORmnnHIZY9vfzYb748clo9Bj
	 uBFY5kEkzD3VWBWS5yEtn0oVgwj27mrKRhCwz5UnA+PGKHfbLsIqcNYSWfdJG4+ifW4Lb
	 E45Jy3349BEkDtU0Hs8V/WNfrGQvWEs+fLm8pzIjkTJCJmi4nrkZ3tuTfzL5FE6Az/93G
	 nwMORlH8TRaGcgvt5LbpG43HfyyyDswPQY9PI+RZNttwb5x8IGW6K67896oNM7PCl6bEK
	 oGzX1kgXQgQzmkwbKO8RMragPXGHdeIK2qcZWmVGW6Zqxllc7gkR8Dttdc7XH9dL2EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YyFFEgrIzbe89LO2NKnlpgXodDQuwfCClQtpNz60BBc=;
	b=DTONhK5rm+o9vsRxdjUsoE9ohNjXScC51+tcu5weRLCuixK7VZC/iuXyDw8HdUxsPhCJ
	 L2ZIO5pZn8zckW9wuA67ovalxk2cUAIctELfj1ku9bDzlBpXugPkdFtgUB0AQkz94K1hl
	 MPX10xua3HqeeDh54dBdFwNgtRQsryjjhj36/Kd5e2Zb7U+/qM+zucKgfmRltCM+IhBpQ
	 3PRZShS/6ZdEs3U2D5ymdbkeoqMJ+qO7qQGl7ubaEQB7VI1tOTHqN7gkkSeD/nX/QjZM9
	 tv5sFihwTnBVHm+yIj2wZVi+cTlmqXbE+YTX1SJizyYiK/j0QrbCTYxNtIEdFybkVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs4fcQgn;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F5A606A33A
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 03:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F5A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs4fcQgn
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f1d18fbb98so25914335ad.3
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 19:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701932; x=1797306732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyFFEgrIzbe89LO2NKnlpgXodDQuwfCClQtpNz60BBc=;
        b=rs4fcQgn8CtlsM049VjxA4YcbYUpnx7YQMcNeihTCouGj5paazGTgSIZTY5b0oyPqs
         YVy+Gc7IZXF6qz0CSmE5hnvopD3KuZFbem9PwMANegXyQv+QsaXC9jZ6FbE5C3o99KcI
         Gz3gbi75fMC+7aqe8dk6J82EZ87OA61CLkmYGeRo8pNvncq0MI47XAfz2FXZNRjDT+Ty
         ybZU+bbPwYlJcBI3oAB794JsOnhWCQ5y7rJa1Fw5Umhn3fAV6i2HT8mqsK6cyw0OF1hL
         moM6TdQhGyFO/K6isY41uJq5rGCQV2yVLIs88BU9wNJP7onFSHf1IBQ0rIAsj0u/zq91
         2kEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701932; x=1797306732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YyFFEgrIzbe89LO2NKnlpgXodDQuwfCClQtpNz60BBc=;
        b=qFcnchC+3FFI3Mm/NIzdAsreMhCHa8hCgXmHnkvBFaaFcgzf7kJTdkr9X3dUX62pdT
         TRZps9uDUmQGdKN7zzBaMp6CnxA2grKQVTWP+Y7ogKPcEQOEzFltDAdei9s+JYJz0cKG
         NoQOYcVqXAOIx4lAx/fvp5dqxWp7peATp/UyJQYgpMQftLzxFxktdIxuT5FhA5tHB5Ml
         NtXCxpwKgYEVRU5FmnGAkviAEYwfA3JKzm690O0FgTksK5ZPYXYwoaoXs2Ncu33iBYqa
         GV/FDx0zLIJLi4xBXHMLa/NZZhLwijnBZ2/cmYp986XjIWseUp7nZ0qQGMFStEGbYNtP
         OARg==
X-Forwarded-Encrypted: i=1; AL+hErHC2dwuECWAD6mCxhh2sreBxMrDMc1NYs0Qrd+qX9gSzlw9yvi1D9a6WhzZLAEGL1bATP3ENqoFagtTkBEfaNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEje4xUzt8Txpy3VvD8ZhuRXwHbblz3CqzgykG/nHV467vpogCD
	Xl2O/keUicWx4cZ2f2yj7ta0JGjLaQkJpIldzuhMZN9VQOAuxWOo0RYC
X-Gm-Gg: AZFdTZdgOqaxs96LLJHeTNWavlZ7HrL4HmCsVlVPT790Rjhd/eKk1Jjwmc1Hyyuw1eM
	WPOXITYVgiTaiQeJsumBG1QfsOpIvzw7SXpd8gKyoN8BTZ0Q5x713yFurTxIKF50zmqy1Rgvnwa
	aChiC/puheZRZmT1Wf387EeC+t5a45cxXpXff8er515VxzeBsimu1cVyhtHfbM2NLh4A+GBNoPh
	geQ9848xPLcMPfvA+17riKCTSwCUIo65754P2zv+w6kzWxvziiFaMgtsq90jYVXvqKKELb59Hvw
	GmwSY1mJL84UyZgHT9JON9E+awDZKH9bV054GO9YBSaPDf++nSa45e7b2Al078+NOUdcNfKKe2l
	cXpXJE+bakx0Lq5azDdIGcHn1Jrsnk0XvePpf0Q71pHTpFFvDJ1cOfoW2KYfZ/E2Bpt3iEhC+SQ
	PN2FYOvmivAVQfSQExsKFu1NxcaemI/subyP9skC+1aazV6y9IE1ynrqXNSLSbUdySNUh3zhj2O
	I8apVaxKvRGfi8KoBhNUkQPr691kjeasVVT8z3fE+tZVMZDSaN2vQ2+WL7CZUlBxwxKxpZ1hcqI
	NU5tCnwHdVkjmg18hbCQcPXKGhfC45Bzfn+QfKtwpYl0tcu0D9SBx0yH3V3n1jE74BjG8tXl
X-Received: by 2002:a17:903:41c3:b0:2ed:379:159f with SMTP id d9443c01a7336-2f1ba139d91mr120218585ad.20.1796701932204;
        Mon, 07 Dec 2026 19:52:12 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:9507:148b:5e4e:9e0c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm59246215ad.7.2026.12.07.19.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:52:11 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: [PATCH v9 3/5] tracing: Add stackmap statistics interface
Date: Tue,  8 Dec 2026 11:51:11 +0800
Message-Id: <20261208035113.853398-4-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208035113.853398-1-lipengfei28@xiaomi.com>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com>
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

From: Pengfei Li <lipengfei28@xiaomi.com>

Add stack_map_stat to report the map generation, the elements used, the
stacks recorded as a cookie, and the stacks the map could not store
because the element pool or the probe limit was exhausted, so that users
can tell when the map is too small.

Assisted-by: LLM
Signed-off-by: Pengfei Li <lipengfei28@xiaomi.com>
---
 kernel/trace/trace.c          |  4 ++
 kernel/trace/trace_stackmap.c | 84 ++++++++++++++++++++++++++++++++++-
 kernel/trace/trace_stackmap.h |  1 +
 3 files changed, 88 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index ced7c65943a9..d80efb5ff880 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -2211,6 +2211,9 @@ static __init void stackmap_init_tracefs(void)
 		return;
 	}
 
+	trace_create_file("stack_map_stat", TRACE_MODE_READ, NULL,
+			  &global_trace, &ftrace_stackmap_stat_fops);
+
 	guard(mutex)(&trace_types_lock);
 	stackmap_state = STACKMAP_INIT_READY;
 	/* trace_options=stackmap on the command line */
@@ -4416,6 +4419,7 @@ static const char readme_msg[] =
 #ifdef CONFIG_FTRACE_STACKMAP
 	"  stack_map\t\t- Stacks recorded as cookies with options/stackmap\n"
 	"\t\t\t  Write '0' to reset it, 'free' to release it\n"
+	"  stack_map_stat\t- Usage of the stack map\n"
 #endif
 #ifdef CONFIG_DYNAMIC_EVENTS
 	"  dynamic_events\t\t- Create/append/remove/show the generic dynamic events\n"
diff --git a/kernel/trace/trace_stackmap.c b/kernel/trace/trace_stackmap.c
index 55ce8df6d2db..076e82dbc4d1 100644
--- a/kernel/trace/trace_stackmap.c
+++ b/kernel/trace/trace_stackmap.c
@@ -42,6 +42,8 @@ struct ftrace_stackmap {
 	atomic_t		resetting;
 	u32			generation;
 	refcount_t		ref;
+	atomic_long_t __percpu	*successes;
+	atomic_long_t __percpu	*fallbacks;
 };
 
 /* Serializes tracefs readers against reset. */
@@ -73,6 +75,8 @@ static struct stackmap_elt *stackmap_get_elt(struct ftrace_stackmap *smap)
 
 static void ftrace_stackmap_destroy(struct ftrace_stackmap *smap)
 {
+	free_percpu(smap->fallbacks);
+	free_percpu(smap->successes);
 	vfree(smap->elts);
 	vfree(smap->entries);
 	kfree(smap);
@@ -100,6 +104,14 @@ static struct ftrace_stackmap *ftrace_stackmap_create(void)
 	if (!smap->elts)
 		goto fail;
 
+	smap->successes = alloc_percpu(atomic_long_t);
+	if (!smap->successes)
+		goto fail;
+
+	smap->fallbacks = alloc_percpu(atomic_long_t);
+	if (!smap->fallbacks)
+		goto fail;
+
 	smap->hash_seed = get_random_u32();
 	smap->generation = stackmap_next_gen;
 	refcount_set(&smap->ref, 1);
@@ -149,6 +161,7 @@ static void stackmap_put(struct ftrace_stackmap *smap)
 static void stackmap_reset(struct trace_array *tr)
 {
 	struct ftrace_stackmap *smap = stackmap_locked(tr);
+	int cpu;
 
 	if (!smap)
 		return;
@@ -161,6 +174,10 @@ static void stackmap_reset(struct trace_array *tr)
 		memset(smap->entries, 0, sizeof(*smap->entries) * smap->map_size);
 		memset(smap->elts, 0, sizeof(*smap->elts) * smap->max_elts);
 		atomic_set(&smap->next_elt, 0);
+		for_each_possible_cpu(cpu) {
+			atomic_long_set(per_cpu_ptr(smap->successes, cpu), 0);
+			atomic_long_set(per_cpu_ptr(smap->fallbacks, cpu), 0);
+		}
 		smap->generation++;
 	}
 
@@ -194,6 +211,11 @@ static int stackmap_free(struct trace_array *tr, struct ftrace_stackmap *self)
 	return ret;
 }
 
+static void stackmap_count(atomic_long_t __percpu *counter)
+{
+	atomic_long_add_unless(this_cpu_ptr(counter), 1, LONG_MAX);
+}
+
 bool ftrace_stackmap_get_cookie(struct trace_array *tr,
 				unsigned long *ips, unsigned int nr_entries,
 				u64 *cookie)
@@ -228,8 +250,12 @@ bool ftrace_stackmap_get_cookie(struct trace_array *tr,
 		if (test_key == key_hash) {
 			val = stackmap_load_elt(entry);
 			/* Insert in progress; from NMI it may be the interrupted one. */
-			if (!val)
+			if (!val) {
+				/* Or the pool ran out after the slot was claimed. */
+				if (atomic_read(&smap->next_elt) >= smap->max_elts)
+					stackmap_count(smap->fallbacks);
 				return false;
+			}
 			if (READ_ONCE(val->nr) == nr_entries &&
 			    memcmp(val->ips, ips, trace_len) == 0) {
 				atomic_add_unless(&val->ref_count, 1, INT_MAX);
@@ -258,8 +284,10 @@ bool ftrace_stackmap_get_cookie(struct trace_array *tr,
 		probes++;
 	}
 
+	stackmap_count(smap->fallbacks);
 	return false;
 found:
+	stackmap_count(smap->successes);
 	*cookie = ((u64)smap->generation << FTRACE_STACKMAP_COOKIE_GEN_SHIFT) | idx;
 	return true;
 }
@@ -419,3 +447,57 @@ const struct file_operations ftrace_stackmap_fops = {
 	.llseek		= seq_lseek,
 	.release	= stackmap_release,
 };
+
+static int stackmap_stat_show(struct seq_file *m, void *v)
+{
+	struct trace_array *tr = m->private;
+	struct ftrace_stackmap *smap;
+	u64 successes = 0, fallbacks = 0;
+	int cpu;
+
+	/* Reset and free also take trace_types_lock. */
+	guard(mutex)(&trace_types_lock);
+	smap = stackmap_locked(tr);
+	if (!smap)
+		return 0;
+
+	for_each_possible_cpu(cpu) {
+		successes += atomic_long_read(per_cpu_ptr(smap->successes, cpu));
+		fallbacks += atomic_long_read(per_cpu_ptr(smap->fallbacks, cpu));
+	}
+
+	seq_printf(m, "generation: %u\n", smap->generation);
+	seq_printf(m, "entries: %d\n", atomic_read(&smap->next_elt));
+	seq_printf(m, "capacity: %u\n", smap->max_elts);
+	seq_printf(m, "successes: %llu\n", successes);
+	seq_printf(m, "fallbacks: %llu\n", fallbacks);
+	return 0;
+}
+
+static int stackmap_stat_open(struct inode *inode, struct file *file)
+{
+	struct trace_array *tr = inode->i_private;
+	int ret;
+
+	ret = tracing_check_open_get_tr(tr);
+	if (ret)
+		return ret;
+
+	ret = single_open(file, stackmap_stat_show, tr);
+	if (ret)
+		trace_array_put(tr);
+	return ret;
+}
+
+static int stackmap_stat_release(struct inode *inode, struct file *file)
+{
+	trace_array_put(inode->i_private);
+	return single_release(inode, file);
+}
+
+const struct file_operations ftrace_stackmap_stat_fops = {
+	.open		= stackmap_stat_open,
+	.read		= seq_read,
+	.llseek		= seq_lseek,
+	.release	= stackmap_stat_release,
+};
diff --git a/kernel/trace/trace_stackmap.h b/kernel/trace/trace_stackmap.h
index 9fccea9eeec6..f3360d0df98c 100644
--- a/kernel/trace/trace_stackmap.h
+++ b/kernel/trace/trace_stackmap.h
@@ -18,5 +18,6 @@ bool ftrace_stackmap_get_cookie(struct trace_array *tr,
 				u64 *cookie);
 
 extern const struct file_operations ftrace_stackmap_fops;
+extern const struct file_operations ftrace_stackmap_stat_fops;
 
 #endif /* _TRACE_STACKMAP_H */
-- 
2.34.1

