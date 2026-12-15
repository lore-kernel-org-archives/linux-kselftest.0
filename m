Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343107;
	b=2HBq079t+jNvhlbOYWm1/SOpOi/AYnGFU0ilaVbOliuIC9E+5sJ9/MVpPObaRA1xT6eD
	 MUNNBOKMqQeM8J8/OQDWtsft0nvSRlbHdIcd2ugvTadvZVOTGqxx1IO7poxI6AukmF7We
	 TyHF0Fc1Kk7EVKvZFlW5WYchJ8UVQ6XQ9lg9UKII4K6SCAsYSgybzmqcc9iqP5qnwVQCA
	 CPKl6+/RE13VA0GM8oZ+L9cJPYLjWHzDJpPasAo0ZLAutpP3lQ/xhSJFUyxZ2J93491RB
	 mNLVMOi/rQbzQZANZgtrTvsJwgT3PVMLBFh5+O3jFK4p9r+McdU6n8rj+CmlZkvoXPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343107;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=YkeCfyeSTYno4kH4dVWMtUy1kDjsMOEKMwjsS1iazNM=;
	b=d++n67VC5ESObVQP4CCMqY4BNtetTFeQL3VcUYKrSWWNY3l5Cjgcpt+664KwwEWwq325
	 EJnRTq/elZ8GTH+HUuTAM+3SCL6Uy8ngrMKAnegrP+tQ5pBw5iAa0wA309jeq23k4URdN
	 8IQM2zODoPxPfYv49eINxVjTEgdqnmwaIH+ahtPZo0ADpf9nVMqvraxYzCNxhZTc3NpWg
	 0bbnJsN4FUP2a2Pdb9zeCSt2PrR7KZiN+xM5Qoy9BkgY1B2jTlH9XOUCueCXR3HdHOsGe
	 Oq+R22NOLyTgEOWdZ4idKuChln0qQYvFMfaID/TZ/7DItxxggDDA7PFwWRbS2CxYq8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qemYNoxb;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E95606A33E
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 13:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E95606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qemYNoxb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EAF834E419C9;
	Tue, 15 Dec 2026 13:58:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B713560080;
	Tue, 15 Dec 2026 13:58:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C4D89103C1BF7;
	Tue, 15 Dec 2026 14:58:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797343104; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YkeCfyeSTYno4kH4dVWMtUy1kDjsMOEKMwjsS1iazNM=;
	b=qemYNoxbVhnSK162UR8mmvqgihKn1jDVmF7uuHfXKIFsDAbsJQdi3h6/Kzt+QDMRjtAJZr
	M9I9UnYfdUH3jaaHuZYON58mFuV8fJ2rAO9Ia4o+DHXohLLjbtcDR60ww/dPqpvXuCfUUQ
	9MMqYMyHktSOG8Ps5yaZsZU01iFY0orlWopcMzyp+P5ruGdqVVfrdTJh/NoxHKq+Y/eTzE
	6+pfLTa8YVcMkExRyiPV+ctzIJgTMJ15/U+qPe2yhlHAX5h4b+xDA6fFsXMhoVKMjh2+tm
	J5cAj0Vrxte+DZwzocMOUF4Xkiu05PwFkVPfj+bOPy9enOs4uyNzOHrpf8ldzg==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Tue, 15 Dec 2026 14:57:58 +0100
Subject: [PATCH bpf-next 6/6] samples/bpf: drop sampleip example
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-clean_bpf_samples-v1-6-2095cdeda6a4@bootlin.com>
References: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
In-Reply-To: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>, Shuah Khan <shuah@kernel.org>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The sampleip sample shows how to attach a perf_event program and to
profile functions. The sample behavior is already covered by
selftests:
- the perf_event_stackmap already involves an perf_event program
- PT_REGS_IP is used in a few selftests (test_perf_skip, bpf_iter_tasks,
  rc_read_lock)
- the map manipulation isn't really specific to perf

As the sample features are already covered by selftests, drop it.

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore      |   1 -
 samples/bpf/Makefile        |   3 -
 samples/bpf/sampleip_kern.c |  38 -------
 samples/bpf/sampleip_user.c | 234 --------------------------------------------
 4 files changed, 276 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index aff7715a981f..298124e90c04 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -8,7 +8,6 @@ lwt_len_hist
 map_perf_test
 offwaketime
 per_socket_stats_example
-sampleip
 sock_example
 sockex1
 sockex2
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index 0111b98080e7..314026493e8c 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -22,7 +22,6 @@ tprogs-y += offwaketime
 tprogs-y += spintest
 tprogs-y += map_perf_test
 tprogs-y += xdp_router_ipv4
-tprogs-y += sampleip
 tprogs-y += tc_l2_redirect
 tprogs-y += lwt_len_hist
 tprogs-y += xdp_tx_iptunnel
@@ -60,7 +59,6 @@ lathist-objs := lathist_user.o
 offwaketime-objs := offwaketime_user.o $(TRACE_HELPERS)
 spintest-objs := spintest_user.o $(TRACE_HELPERS)
 map_perf_test-objs := map_perf_test_user.o
-sampleip-objs := sampleip_user.o $(TRACE_HELPERS)
 tc_l2_redirect-objs := tc_l2_redirect_user.o
 lwt_len_hist-objs := lwt_len_hist_user.o
 xdp_tx_iptunnel-objs := xdp_tx_iptunnel_user.o
@@ -93,7 +91,6 @@ always-y += offwaketime.bpf.o
 always-y += spintest.bpf.o
 always-y += map_perf_test.bpf.o
 always-y += parse_varlen.o parse_simple.o parse_ldabs.o
-always-y += sampleip_kern.o
 always-y += lwt_len_hist.bpf.o
 always-y += xdp_tx_iptunnel_kern.o
 always-y += test_map_in_map.bpf.o
diff --git a/samples/bpf/sampleip_kern.c b/samples/bpf/sampleip_kern.c
deleted file mode 100644
index a3f8a3998e0a..000000000000
--- a/samples/bpf/sampleip_kern.c
+++ /dev/null
@@ -1,38 +0,0 @@
-/* Copyright 2016 Netflix, Inc.
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms of version 2 of the GNU General Public
- * License as published by the Free Software Foundation.
- */
-#include <linux/ptrace.h>
-#include <uapi/linux/bpf.h>
-#include <uapi/linux/bpf_perf_event.h>
-#include <bpf/bpf_helpers.h>
-#include <bpf/bpf_tracing.h>
-
-#define MAX_IPS		8192
-
-struct {
-	__uint(type, BPF_MAP_TYPE_HASH);
-	__type(key, u64);
-	__type(value, u32);
-	__uint(max_entries, MAX_IPS);
-} ip_map SEC(".maps");
-
-SEC("perf_event")
-int do_sample(struct bpf_perf_event_data *ctx)
-{
-	u64 ip;
-	u32 *value, init_val = 1;
-
-	ip = PT_REGS_IP(&ctx->regs);
-	value = bpf_map_lookup_elem(&ip_map, &ip);
-	if (value)
-		*value += 1;
-	else
-		/* E2BIG not tested for this example only */
-		bpf_map_update_elem(&ip_map, &ip, &init_val, BPF_NOEXIST);
-
-	return 0;
-}
-char _license[] SEC("license") = "GPL";
diff --git a/samples/bpf/sampleip_user.c b/samples/bpf/sampleip_user.c
deleted file mode 100644
index 9283f47844fb..000000000000
--- a/samples/bpf/sampleip_user.c
+++ /dev/null
@@ -1,234 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * sampleip: sample instruction pointer and frequency count in a BPF map.
- *
- * Copyright 2016 Netflix, Inc.
- */
-#include <stdio.h>
-#include <stdlib.h>
-#include <unistd.h>
-#include <errno.h>
-#include <signal.h>
-#include <string.h>
-#include <linux/perf_event.h>
-#include <linux/ptrace.h>
-#include <linux/bpf.h>
-#include <bpf/bpf.h>
-#include <bpf/libbpf.h>
-#include "perf-sys.h"
-#include "trace_helpers.h"
-
-#define DEFAULT_FREQ	99
-#define DEFAULT_SECS	5
-#define MAX_IPS		8192
-
-static int map_fd;
-static int nr_cpus;
-static long _text_addr;
-
-static void usage(void)
-{
-	printf("USAGE: sampleip [-F freq] [duration]\n");
-	printf("       -F freq    # sample frequency (Hertz), default 99\n");
-	printf("       duration   # sampling duration (seconds), default 5\n");
-}
-
-static int sampling_start(int freq, struct bpf_program *prog,
-			  struct bpf_link *links[])
-{
-	int i, pmu_fd;
-
-	struct perf_event_attr pe_sample_attr = {
-		.type = PERF_TYPE_SOFTWARE,
-		.freq = 1,
-		.sample_period = freq,
-		.config = PERF_COUNT_SW_CPU_CLOCK,
-		.inherit = 1,
-	};
-
-	for (i = 0; i < nr_cpus; i++) {
-		pmu_fd = sys_perf_event_open(&pe_sample_attr, -1 /* pid */, i,
-					    -1 /* group_fd */, 0 /* flags */);
-		if (pmu_fd < 0) {
-			fprintf(stderr, "ERROR: Initializing perf sampling\n");
-			return 1;
-		}
-		links[i] = bpf_program__attach_perf_event(prog, pmu_fd);
-		if (libbpf_get_error(links[i])) {
-			fprintf(stderr, "ERROR: Attach perf event\n");
-			links[i] = NULL;
-			close(pmu_fd);
-			return 1;
-		}
-	}
-
-	return 0;
-}
-
-static void sampling_end(struct bpf_link *links[])
-{
-	int i;
-
-	for (i = 0; i < nr_cpus; i++)
-		bpf_link__destroy(links[i]);
-}
-
-struct ipcount {
-	__u64 ip;
-	__u32 count;
-};
-
-/* used for sorting */
-struct ipcount counts[MAX_IPS];
-
-static int count_cmp(const void *p1, const void *p2)
-{
-	return ((struct ipcount *)p1)->count - ((struct ipcount *)p2)->count;
-}
-
-static void print_ip_map(int fd)
-{
-	struct ksym *sym;
-	__u64 key, next_key;
-	__u32 value;
-	int i, max;
-
-	printf("%-19s %-32s %s\n", "ADDR", "KSYM", "COUNT");
-
-	/* fetch IPs and counts */
-	key = 0, i = 0;
-	while (bpf_map_get_next_key(fd, &key, &next_key) == 0) {
-		bpf_map_lookup_elem(fd, &next_key, &value);
-		counts[i].ip = next_key;
-		counts[i++].count = value;
-		key = next_key;
-	}
-	max = i;
-
-	/* sort and print */
-	qsort(counts, max, sizeof(struct ipcount), count_cmp);
-	for (i = 0; i < max; i++) {
-		if (counts[i].ip > _text_addr) {
-			sym = ksym_search(counts[i].ip);
-			if (!sym) {
-				printf("ksym not found. Is kallsyms loaded?\n");
-				continue;
-			}
-
-			printf("0x%-17llx %-32s %u\n", counts[i].ip, sym->name,
-			       counts[i].count);
-		} else {
-			printf("0x%-17llx %-32s %u\n", counts[i].ip, "(user)",
-			       counts[i].count);
-		}
-	}
-
-	if (max == MAX_IPS) {
-		printf("WARNING: IP hash was full (max %d entries); ", max);
-		printf("may have dropped samples\n");
-	}
-}
-
-static void int_exit(int sig)
-{
-	printf("\n");
-	print_ip_map(map_fd);
-	exit(0);
-}
-
-int main(int argc, char **argv)
-{
-	int opt, freq = DEFAULT_FREQ, secs = DEFAULT_SECS, error = 1;
-	struct bpf_object *obj = NULL;
-	struct bpf_program *prog;
-	struct bpf_link **links;
-	char filename[256];
-
-	/* process arguments */
-	while ((opt = getopt(argc, argv, "F:h")) != -1) {
-		switch (opt) {
-		case 'F':
-			freq = atoi(optarg);
-			break;
-		case 'h':
-		default:
-			usage();
-			return 0;
-		}
-	}
-	if (argc - optind == 1)
-		secs = atoi(argv[optind]);
-	if (freq == 0 || secs == 0) {
-		usage();
-		return 1;
-	}
-
-	/* initialize kernel symbol translation */
-	if (load_kallsyms()) {
-		fprintf(stderr, "ERROR: loading /proc/kallsyms\n");
-		return 2;
-	}
-
-	/* used to determine whether the address is kernel space */
-	_text_addr = ksym_get_addr("_text");
-	if (!_text_addr) {
-		fprintf(stderr, "ERROR: no '_text' in /proc/kallsyms\n");
-		return 3;
-	}
-
-	/* create perf FDs for each CPU */
-	nr_cpus = sysconf(_SC_NPROCESSORS_ONLN);
-	links = calloc(nr_cpus, sizeof(struct bpf_link *));
-	if (!links) {
-		fprintf(stderr, "ERROR: malloc of links\n");
-		goto cleanup;
-	}
-
-	snprintf(filename, sizeof(filename), "%s_kern.o", argv[0]);
-	obj = bpf_object__open_file(filename, NULL);
-	if (libbpf_get_error(obj)) {
-		fprintf(stderr, "ERROR: opening BPF object file failed\n");
-		obj = NULL;
-		goto cleanup;
-	}
-
-	prog = bpf_object__find_program_by_name(obj, "do_sample");
-	if (!prog) {
-		fprintf(stderr, "ERROR: finding a prog in obj file failed\n");
-		goto cleanup;
-	}
-
-	/* load BPF program */
-	if (bpf_object__load(obj)) {
-		fprintf(stderr, "ERROR: loading BPF object file failed\n");
-		goto cleanup;
-	}
-
-	map_fd = bpf_object__find_map_fd_by_name(obj, "ip_map");
-	if (map_fd < 0) {
-		fprintf(stderr, "ERROR: finding a map in obj file failed\n");
-		goto cleanup;
-	}
-
-	signal(SIGINT, int_exit);
-	signal(SIGTERM, int_exit);
-
-	/* do sampling */
-	printf("Sampling at %d Hertz for %d seconds. Ctrl-C also ends.\n",
-	       freq, secs);
-	if (sampling_start(freq, prog, links) != 0)
-		goto cleanup;
-
-	sleep(secs);
-	error = 0;
-
-cleanup:
-	sampling_end(links);
-	/* output sample counts */
-	if (!error)
-		print_ip_map(map_fd);
-
-	free(links);
-	bpf_object__close(obj);
-	return error;
-}

-- 
2.56.1

