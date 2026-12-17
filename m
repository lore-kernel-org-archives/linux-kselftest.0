Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472582;
	b=3dZaO1tfU8e2S4GaZ100YO6L6Rf00+KoGpRLeiWcP9j4Bm3qFtb5LeTg178vh+fAKbxd
	 YOpmNRoe0FVyYg7A5sqU1UM+pdpPk4a/1oFuHsth8O2x3tUmSAXJRxXuw8vqzaJaQj9mF
	 U8RPM0vcNfymJvcP1ooPkyG/33aUp2uIXG1n6L4WjBft0CM9i+pjrhpiu22sRkbkeKIEv
	 /vqXTaIq9XKDATrX3iP59v60CzE/tMbj6hx5nVPzgabKHPC4WIdEwWfBSE73i3SquIxRc
	 fPWyf46O1xQRVUqteG6uTpRZBzSC0KTFtj3XVEMAUIWUNv6Vjf5bqbB6tqKjo5Gh24A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aNWUr0P7Ac8+bogTWgoiP03Ym4db+XD4VU6v0PhTAtQ=;
	b=R7KshmC2JNIZyHp/MI0Vur7TrquQMp6QZhucyGngYfZOaUhr3aSBjS58CCoY3M+KG0kR
	 5+RQPA/kAjb68BOZ7Mu0iGgdz8iqWEDM8dFLkwtTP9ndJ+KqwBaUyqnwMmwgN2XtTwnFM
	 qj85yhDhY4SJzPDCoUwTwnmX1DAfm1scCj+reDgJtruTYmyWulkhrLs7GoB6sIiEjGYY7
	 CQjblEGYcLpy1lnqikWYvtLGHBIWs0+t5U5J85sXK+rSP/70uEFNWnu8xfPpEhU2lBq9h
	 BvOIriz7hAyq0wmpGY2YNLqKghP+FbgsivihznWexW3hbKXTtZ3hnGU+sMCzS3czwZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4glWgbx;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124F1606A327
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 01:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4glWgbx
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso117298e87.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 17:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472579; x=1798077379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aNWUr0P7Ac8+bogTWgoiP03Ym4db+XD4VU6v0PhTAtQ=;
        b=U4glWgbxYdA+DD9s5hBFInNCk127EqBXRgLmjjQyFc/sCmAkQluiEClRPcgkM/tl9f
         O1UwEoPmyO+X8shUARiqt4nF74Hdo8gTriGNgLtkX1neVzCSPYDpX2+PuAD3xS8qLQez
         lw9t6zJLMkH3Pp7wY1IuDX9nG9pPAq0Y85Uhz3l6mzeRI5X4nzpYC4gSUlv7Q/C7L9H2
         9pSuRkBqv1VqkGmuhaWCGVHYLof4khgM6HYgKld290iscra4TpDBHiSna5wk5TzMjXHH
         rHSmN9TJNFrhHKVlYYvVBEC88pjpYfEEMzwcg6mjatiOc1lIeLV2FJ151j5qv6iJ3g14
         9crQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472579; x=1798077379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aNWUr0P7Ac8+bogTWgoiP03Ym4db+XD4VU6v0PhTAtQ=;
        b=IefG0N7wovuZBeznEPernKiCN8Qz4OTU/RcSoKC53A7u+uR4/7DjxwS4LI7xsLjr8E
         WilWjZ1ITGPW6mKWsEp3/qdJc98HyPvY6A9IowQQNSfH29UbOlnBk3XVzV1vxPvqISOc
         +52GbFiDzM2mAPDlPGUXW0ZpeBTN1OAqK0sUAL9M2K0dB5QZdOeKSpk9/elBgmxkI6E+
         39wNuSkMMD3UgnW8hG9spXxHK/OXQPo+aSjqZ6HnRGfQ/plHzC3hmCg8obbr9rHGifrZ
         YaCyH5/zPMhMMv9m3AzcuM0znx1FBz39RDbO4X1saV0xFq3FLWTjahvaeoEtilwAdZei
         M4Tw==
X-Forwarded-Encrypted: i=1; AL+hErGxTTpTCoGyMP97Vj5X1RpGNUmTJLZCMruGIk7amGojfpg66QvMe0b7sc5Z3tLjhn299AtSDclmb5qSkoTY+Os=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKt3K7w0BgKW5/o/Q3lEiLHzBsBYhyQirDlHpjR+Ig+M71/5Vy
	scgiWlKUCYNHpVTOs7AusMmoS8xY05gRlett9LrB6SFvrzJUDGunq40Z
X-Gm-Gg: AZFdTZeJI5f3/907b/yr99JrnWdUMrFu4D7ZZF52QGUH7YEHhRbErvvP/184U9u6rUI
	d+Gq8wkXB4veBVbdFUaWncopNUJwsBRgl0C4MZCFUDDshGpWWqWaOSj6R8bFEKbaSCbDSlmvoWe
	14XgS6gMCmbmuXBbgtdxUs9eIi3L33cEpS7e14lzmfRenQ3uwHUQz8fSV8go9LBTikht3m4TXBu
	HXnYxzXQ6h1BfNAV+P9oPEdHJ54SXLYBO8JxWzHUGcDtftkimdlX/WgdiZs+6KdmQoFuAAFNnqu
	eMBEZine1DLGHyCy869C73ykI93QCWmakyGwd+ZdfKezf1TMkrSpE+GOD3z4nukQE2RbeBBOI+m
	7r14SX56ft08pSgtHaYfpn5T0xK7ExGzNwdy7y7RofQ4YbICRwv8yyM4RIZzZ9FEAeAyK+hbUJp
	Idis6xsns3ppv33YS6lXSlPmv4O2fl2IyWuL/JprOH7k5GGi6E8rjF0QgFk4fRdhd7nz5smFO6O
	UsTTHJO2i9ziBBB9CE8xhzg8zb9B3i6BZ2Nk1i7EkXGc3DR82hIuvAMwrWHFFLvKxxTQt2IX5s4
	MbM6Qjm4QyPhO3hq/4fdD/NjUaezJWEJgeB08WuS0Ic4I/IgbC3FJPWr4J5tcd9XZFWaEExkVm+
	XYpfAwnvRDpCZs7cXHidUMA==
X-Received: by 2002:a05:6512:3b11:b0:5bf:ce20:57e8 with SMTP id 2adb3069b0e04-5c55ae9a9c3mr73101e87.40.1797472578986;
        Wed, 16 Dec 2026 17:56:18 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm1468166e87.55.2026.12.16.17.56.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:56:17 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: [PATCH bpf-next v2 1/4] bpf: Fix uprobe_multi pid filter once the thread group leader exits
Date: Thu, 17 Dec 2026 02:55:41 +0100
Message-ID: <20261217015555.30191-2-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217015555.30191-1-od.bjerke@gmail.com>
References: <20261217015555.30191-1-od.bjerke@gmail.com>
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

uprobe_multi_link_filter() accepts only link->task->mm. If the thread
group leader exits before the rest of the group, its ->mm is NULL, and
the filter rejects the target. The target then gets no new breakpoints,
whether on attach or in new mappings, and loses those it has when
another consumer of the same uprobe unregisters.

Compare with the mm of the first thread that still has one, as Oleg
suggested [1]. The leader is first on the thread list, so the loop stops
there unless it has exited.

uprobe_prog_run() has used same_thread_group() since commit 900f362e2062
("bpf: Fix uprobe multi pid filter check"), so it isn't affected.

Fixes: b733eeade420 ("bpf: Add pid filter support for uprobe_multi link")
Suggested-by: Oleg Nesterov <oleg@redhat.com>
Link: https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/ # [1]
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
Please queue for stable. Kernels without 900f362e2062, such as 6.6.y,
need that commit too: their uprobe_prog_run() rejects every thread
once the leader has exited, so this alone gives the target breakpoints
that only trap.
---
 kernel/trace/bpf_trace.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 4d59b1b1c6d2..f20f5f7c30ba 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3200,9 +3200,27 @@ static bool
 uprobe_multi_link_filter(struct uprobe_consumer *con, struct mm_struct *mm)
 {
 	struct bpf_uprobe *uprobe;
+	struct task_struct *t;
+	bool ret = false;
 
 	uprobe = container_of(con, struct bpf_uprobe, consumer);
-	return uprobe->link->task->mm == mm;
+
+	/*
+	 * The leader's ->mm is NULL once it has exited, so compare with
+	 * the first thread that still has one.
+	 */
+	rcu_read_lock();
+	for_each_thread(uprobe->link->task, t) {
+		struct mm_struct *t_mm = READ_ONCE(t->mm);
+
+		if (t_mm) {
+			ret = t_mm == mm;
+			break;
+		}
+	}
+	rcu_read_unlock();
+
+	return ret;
 }
 
 static int
-- 
2.50.1 (Apple Git-155)

