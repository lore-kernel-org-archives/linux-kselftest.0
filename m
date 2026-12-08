Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713758;
	b=akXYSJO7od90tikbEa2fnxd/oJpNoR+p0Xl5Aq3sGPACv1eGW0H7SiU2ztr5uyG3zXqo
	 SZjGtabFQH72eicbi2fNcP+SO9LQn4dRSM+aaB1mAVA3dfsdqqJ3XYmgnfxgccldUUrh6
	 IUXDqKmTmuy5NeF683OwxryRxLSU+dUp+RmEK9q2b3erxvoWKMv52iOfJMMRbHeGv+apR
	 cLjqx5Ptv8dykdwAluv7JQ5WOPixokvntLjSj9qA/EL09/jiWK9XghetkTdlNzSAqitgC
	 KcAPC2qYbvykkFKGRGcmiy6kuNnkAfwj1CwyNz7XcxEoepD2BxM8Lrc7qGEVKdGUjGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713758;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l6EH7q28Xx0KqPvbGnbAl2ibfhtAntQUjQU1Om22pK8=;
	b=Xsy8/jAuYBIBdoL1DXC0tzxYvcw3BTStfj7JQnrf0Or4+M8cJzufcBYl930ZdVeYhePJ
	 SsnjlKSew7W2MhwlmQHDDIKUFzPSVJ/WpteCru1zXr4YxehjRCxxpJSLWx1VVcnUAu7OK
	 0hNVV2sWZHfamy3hEwleFtZfCcdyaPzAQoMDHkldTpzticjZ/h+voXLZYDlmClqva6M7T
	 koLHYWOdpJ1bHx7v82TDsU/i44yuW+PG1WNfbNK1peFJmeGzyAlY6YSsDjpuFXIznEe35
	 vt3c7oRvP6MZ9flRvp/Ngx6MVP7QwRKVM3seRiZVQtdESKJkWoVWWkfGkV6eVenTqiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9462F606A339
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 07:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9462F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so6549279eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 23:09:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713757; x=1797318557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6EH7q28Xx0KqPvbGnbAl2ibfhtAntQUjQU1Om22pK8=;
        b=eN2GsttTsKpPHd+boGcQgpkwaQbTCNZIvx9oFGSpGxlOJl4G7Pl4vkxvM8xaQRLoiC
         byqXdMuW8uhjqE2FoR2iAdehFBcWY19rRFWbTWYg0/uCX/zHnTgigsUDcmJnVfeomtze
         57oAkrq8Ihw7nu8HuWQ/v4sNScCJMx3b54Rw0dTNFgc/bHHApSVYHfwcH3MtOKH2PXw2
         ycTZYFDiRcREpbudz+jyrwpRIet/F29IHkUM5z7VA6BkRahDoFF9oYYcBL7rTRmnELYY
         TcCP0ICTf3nE7Jz/5BkB13/JtgwCVxcbx/LZWC4Kh/m+cfZvJdNZ/0+7mSPk/t4theHB
         8Qvg==
X-Forwarded-Encrypted: i=1; AL+hErFK1hUm4d3RmYIiPOjarP61EJ6/A0/UFW0Z4hAdBKCgFuJM3XJskXCfAx7jMLTVRUmlhkj4tF3vtDslEZj6aMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+4t++7n8LL+x9c4thcJkA0HPsRhu/0LGKFsnfcYFOe+pt2fca
	tHF004GaUgZmEN+/TjxErJozG69NYxKNXHmpvdkmWEOFu1KimMaxP20Q
X-Gm-Gg: AZFdTZes9pwuUdEVEDYwNioYjmrxbOM9ebJ/O0gLwVrTew1facFCzRONMCBheGxJxjX
	t8vMq+YykjHv3qOuQ8tXfs8531NCEDsolXReXnc40h3QNMXpJNiZMh5N97a1mIsdZDBnjD5qobZ
	dxQlQ5jU1r6HFBJJ9cQvXfYPXSsEi8UuTv3gqbQUUoAXT6FyLKVOr8GNE1JNCPia4UBal+4OqXF
	bY5iSNUYL11m6i2BtBWNw7IJTxk3nSwHEVMH/RTV/OL6lJG86MUm20qNcwjbbAny74LtRcYPmq5
	ZxqPljEdd2zqnr4JhSNSks+i9Lk9+ym8KSDrvCrA+0jD7YVUOeoV/nSB4J/B/td69QOgYzOuu7X
	hSd8lNKSAcc5ZZ0CND6CI3VedxLbquZqB6Equm+cgwwBcRICQ+V0EF2dg5DRdgb776jTo6zrXSG
	9ezqFINdGBI3+Vz7mO7/c5Ac7d/Ys8JXrzjTb3Mbd76bez4ut0ocTMjVjquLA3YoWCkiXAsc9yK
	oSaf+lqP1U/yFtQ/JfnoJ5Q49M7adCA3O9XXL/IKPtCHhTHy8m6gVJHy6+s9MsVmiI/qskY8sN6
	pbx3lAERwIEQfPPRGnlzd54XfkFoJT4wqkI=
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-38752199c53mr14552774eec.34.1796713756616;
        Mon, 07 Dec 2026 23:09:16 -0800 (PST)
Received: from x1c ([103.158.43.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49652858eec.27.2026.12.07.23.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:09:16 -0800 (PST)
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
To: bpf@vger.kernel.org
Cc: varunrmallya@gmail.com,
	kc@kcsrk.info,
	ngs@cse.iitm.ac.in,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	yonghong.song@linux.dev,
	memxor@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Subject: [PATCH bpf v2 0/2] bpf: Back the full raw_tp context in test_run (OOB read fix)
Date: Tue,  8 Dec 2026 12:39:03 +0530
Message-ID: <20261208070905.128385-1-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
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

The verifier records the furthest ctx byte a program may read in
prog->aux->max_ctx_offset, but bpf_prog_test_run_raw_tp() validates
only the program being run and then hands a ctx_size_in-sized copy to
whatever the program tail-calls.  A caller that never touches ctx
(max_ctx_offset 0) passes the gate, runs with an 8-byte (or NULL)
ctx, and a tail-call target reads past the copy.  With KASAN and
BPF_JIT_KASAN:

  BUG: KASAN: slab-out-of-bounds in bpf_prog_..._target+0x2a/0x259
  Read of size 8 at addr ffff888103c8af18 by task ld-linux-x86-64/104
  Not tainted 7.4.0-rc4-gf7b94a6f8311 #1
   bpf_prog_..._target+0x2a/0x259
   __bpf_prog_test_run_raw_tp+0x5b8/0x900
   bpf_prog_test_run_raw_tp+0x42f/0x7e0
  The buggy address belongs to the cache memdup_user-8 of size 8

Patch 1 gives the copy the full size the verifier permits for raw_tp
programs (MAX_BPF_FUNC_ARGS u64 slots, zeroed) unconditionally, so the
guarantee no longer depends on the entry program's tail_call_reachable
flag.  Patch 2 adds a selftest for the zero-fill.

v1: https://lore.kernel.org/bpf/axPUDKyHAFXUXdp_@x1c/

v1 -> v2:
- Allocate the full raw_tp verifier limit unconditionally instead of
  U16_MAX padding gated on tail_call_reachable. This also covers the
  freplace-extension vector.
- Fixes: tag corrected to 1b4d60ec162f ("bpf: Enable
  BPF_PROG_TEST_RUN for raw_tracepoint").
- Allocation via kzalloc_objs(). copy_from_user() skipped for empty
  input, preserving its old semantics.
- Comment style in test_run.c (multi-line comment convention)
- selftest: check a[0] too, and enforce unrolling portably with the
  paired "#pragma clang loop unroll(full)" + "#pragma GCC unroll 12"
  pattern used in verifier_trip_count.c.
- selftest text made accurate: the 8-byte run may read zeros by luck
  on unpatched kernels. The empty run faults on a NULL ctx there, so
  it runs last.

Pragyansh Chaturvedi (2):
  bpf: Back the full raw_tp context in test_run
  selftests/bpf: Test raw_tp test_run ctx backing for tail calls

 net/bpf/test_run.c                            | 18 +++--
 .../selftests/bpf/prog_tests/tailcalls.c      | 46 ++++++++++++++
 .../selftests/bpf/progs/tailcall_raw_tp_ctx.c | 37 +++++++++++
 3 files changed, 95 insertions(+), 6 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
-- 
2.53.0
