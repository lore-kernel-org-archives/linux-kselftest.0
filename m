Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992854;
	b=jd6c3pg9DpCVkv+VYCAkQBzlQpcq9ChjZf53ZkUVQ7DYHoF6Lf6K9pufOLa4cXPnQAZf
	 dyDqMpWJfgsDdwIyjGrLlf/tZwLn6JHs4MYfnwhnzHO30NxyNxO792nSk1bZiSEDcWoIm
	 xXeKu+FLqGEvyHyZJ6MYEMiMVkWNCgw+3+KMzNC0N798ruI6yrGaYdWotmYJOT9ifKcrA
	 HY9NkQZVzdotT5S4soAWTrB4V7261NhmJWs/YlC66bea6EzpPBOlbtp4nIbxh4PlkBorK
	 LJFqAgnVCQCdC+1Sf+GQfgeIfVBBEoK/tf37uNJYLYq8B+f4WWKtx1KaVkV7rHMDBPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
	b=pDXN22v0+30+3w1pEywQxe4wTe/9MRuOdHA/f5QbZLPdSET67MydafmD+Tfx379C7+Ma
	 mTo/I91lvQu+mp4EaM8TKfMy7X0eFdnQUKnwvvej8MvEZmxepjZf5B2xuk30QVG3o46EP
	 kNPPb4qVCZyDSY9B0aPzne5zbr0nSdy2DUv53VmtL5/dd+ehL+sVKSty6WArsvCOLJa0A
	 NxZkPAQwr6c7NRoKBUW2tbakXcDohwT+cK6sgO6Ff75VN8E/DjXmgm9FDCkj+KvxBxwKl
	 Wqou+ZOhzHZPW3XwBbZ2jXGEbstKd7/yF+Ahp2xblIpUNrmXvMCVTCgHqjG0D0vWBlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZ9O2CXT;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB7C606A325
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 22:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB7C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZ9O2CXT
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso41806405e9.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 14:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795992852; x=1796597652; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
        b=BZ9O2CXT+iaKtnkcOotg+4cRm1WnyuBo46FGPjldaVfmyHNkkhM37OyCDHm0FrxUU4
         wkpuymtVaTAHF3Q+yK6aiG7RTn+c73XIvVPWL7TTmJbbaswrxHKW04N74x2Pt5HypFBp
         PISRaPFufT3p7OPpj1x/8nyEIHEw64xfpQFXqzhzwL2MoCz/kXDb3Det/sbMx6OWvQTJ
         ghRVRnhHVkuy+ScsMY5uBgvf/N6uKYgVfrMHgg5+22i0h6axEHjjJfx+/SB4VILHOImD
         mU9bvVpOuQV+xlYX/M8CiuOKLSAoH1isiw6hV19wwjOCHdz+kZ9lUFq7e+kC2rgKKeAX
         vO0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795992852; x=1796597652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
        b=KTW7XddgijnhBkkafihqWprwfOCMWoNiZSVZNKxXPs+1EnUCxmA50ICvg3aa61ZIfE
         sw7VEAOGq8+UWZZlv2TL1WETphuNj0/20rQNFmInDRfFC+MCqexVjXzlfuYfIpZNuWzl
         nPopPivQ1zIoSNVLC7B6lp8hFf84PxbWw00vmVE+qB1RCUAGyRCufHavqOxESr9RoTa7
         McQDmC9J8P9b9cQ4956e906xwJY5tK4qkvPoP9+YKOjQNT8kZBi5i28/C2iP/8P+W/r8
         LF9kwp/rLeJz1y/sIdG7pg3qGpKODpfxuJe8a+DV+39KIbotfNbG7Gy/mx8Z71UQLEFt
         VhwA==
X-Forwarded-Encrypted: i=1; AL+hErF+aJW4aV+4pzxcoFpyQbTSSNQTqJX2PeUZI0bfdXfTW/qNZoUXuXESEn0KUWmPUIXJZaJOyox6/ld3xuuIFJE=@vger.kernel.org
X-Gm-Message-State: APuU4Z//HCAA6gFkkp1l5Sq7dDdZ4I3CjmyFi8r0493yCpflIaMM3XFH
	k+tQQls4KCsoCzT7gfDxNUcLP1JJH34eJkYF9Ro5xyDtjZ723FoayFrA
X-Gm-Gg: AZFdTZcWPch2im1hvKe9vBEksrblIw8ExPqwvgY/aKEr0hrthS3oK28UKWTqBpynYxI
	LyOXtuIgRlRycFheJ8NyL3AIubLRaXO+1l9FYzJ0aZJruVIzITjvqj3qma09crZwmxrok5ZyGAt
	4hIZ9S5I7mBX++DICPiBjctmmDHX8Oyjg/RdVl9Gy4AldcU7OMp8xmoecQgpkO0XasJ28RP0i0W
	oG8OGgNbagxbf6R8DaacKlFlSrrAZFxpS8XjV0gWuYGNr6K/LtVO0KZTARNEwZZbC1geFo+tMuT
	o+yDG7wY/HJs19c+7O1YXj2LU8DZhU84ZGqSB+i2cVkgUEl+OL41DYzLKXjqNncvMgyRWzBz6K8
	BC8Q9YMZqtuvkn1kpeRT1t3LKpcnprqzRZ3wsvN/NAXOE2+JvXlS/57LRbVdSrZ4m0lCCCtIvcD
	UZKTvwunmXZLH27izOv2wb11S0w0oth8LvquGlzSTEIRNLXvYrzyt2OApYLlacIVZt4QGvfLCHB
	jdWFlWqbPaOLYy5iP6Uz19vJ7xleD8YCKr2iOgBzHNsCOwFoZMCHZWXdhjkNrp+KwaOJeV8921B
	YWwvrTXB6n1OyMJGaPw6iDxXjB1CJekEQ4YMsKpfJVAJIyad2BNaqzC5BxvDF7MBXqYUye+kG54
	agGu68NCL7Qjm1hyVRkrGMsmoT89VRiXovfLICDf3Rxecl6fO2XRd21idIm8RA+tu9jp2e8wX1p
	yrt18iotNX5Fc57o31CiMeNWxu7v85yQ==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr670657395e9.22.1795992852270;
        Sun, 29 Nov 2026 14:54:12 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-a047-bb01-803a-be9e-8fb5-20e9.310.pool.telefonica.de. [2a02:3100:a047:bb01:803a:be9e:8fb5:20e9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm61855325e9.1.2026.11.29.14.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:54:11 -0800 (PST)
Date: Sun, 29 Nov 2026 23:54:10 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	peterz@infradead.org, linux-kernel@vger.kernel.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org, shuah@kernel.org, 
	kees@kernel.org, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, 
	oleg@redhat.com, bestswngs@gmail.com, xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Dominik Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and
 affinity
Message-ID: <awyrCYBrJS-CuBE8@gmail.com>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <87bj79s11m.ffs@fw13>
 <20261128192202.93895-1-kmehltretter@gmail.com>
 <875wxgshou.ffs@fw13>
 <8733sjs408.ffs@fw13>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8733sjs408.ffs@fw13>

On Sun, Nov 29, 2026 at 10:48:39PM +0100, Thomas Gleixner wrote:
> +	/*
> +	 * Remove the task from the MM CID management which is associated to the
> +	 * original MM. This is done here to avoid leaving and rejoining the MM
> +	 * CID management _before_ all threads of the the process have been
> +	 * terrminated. Doing it here guarantees that the MM has only the
> +	 * current task left.
> +	 *

vfork() and CLONE_VM without CLONE_THREAD breaks that assumption:
de_thread() only terminates threads in the same thread group, not other
tasks sharing the MM.

When execve() fails in a CLONE_VM child before the MM switch,
sched_mm_cid_cleanup_execve() modifies the shared MM locklessly while
the parent's threads are still active. Allocation-failure injection on
x86 KVM hits:

  WARNING: kernel/sched/core.c:11198 at sched_mm_cid_after_execve+0x309/0x3a0

Could both hooks move into exec_mmap() instead?

Leave the old MM after mm_exit_exec_release() and join the new one after
mmap_read_unlock(). The only failures in between are killable lock
waits, which require a pending SIGKILL, so the old MM never needs to be
rejoined. This removes new_mm and sched_mm_cid_cleanup_execve(), and
avoids holding the locks across irq_work_sync() and cancel_work_sync().

Thanks,
Karl
---
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -857,6 +857,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 	old_mm = current->mm;
 	/* Clean up futexes and release the mm */
 	mm_exit_exec_release(tsk, old_mm);
+	sched_mm_cid_before_execve(tsk);
 
 	ret = down_write_killable(&tsk->signal->exec_update_lock);
 	if (ret)
@@ -909,6 +910,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 		mmdrop_lazy_tlb(active_mm);
 	}
 	futex_exec_done(tsk);
+	sched_mm_cid_after_execve(tsk);
 	return 0;
 }
 
@@ -1853,7 +1855,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	 */
 	check_unsafe_exec(bprm);
 	current->in_execve = 1;
-	sched_mm_cid_before_execve(current);
 
 	sched_exec();
 
@@ -1866,7 +1867,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (retval < 0)
 		goto out;
 
-	sched_mm_cid_after_execve(current);
 	rseq_execve(current);
 	/* execve succeeded */
 	current->in_execve = 0;
@@ -1885,7 +1885,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (bprm->point_of_no_return && !fatal_signal_pending(current))
 		force_fatal_sig(SIGSEGV);
 
-	sched_mm_cid_after_execve(current);
 	rseq_force_update();
 	current->in_execve = 0;
 
