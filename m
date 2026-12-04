Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387016;
	b=XvaN4nGEV2g6DRoqUFcDqq4oF31Cu0omPQsWKlotEKlWMeEXgn61xnJ+rdfuG/Z1FR9c
	 mzsZzSZM8aA5lkdn7zt8bgCEDNjyUqQIPX1r4jOxvEQzw37kY9ROYEAEVQouK+LU4GoMr
	 H63sWbWOdnXT7BTfIYYFamIbQjVbPRospDdVBaKhJ0pfuwjy0HIwBIWyfHOfpHHrt1ehP
	 1liTqkL0p98xW5Pw/q1rxcBx4TjwemciXi2ALPz/bXBaBWkgGswGYLSYAw0nY2mIFwZHp
	 U9jCtgiB+7L4oPQQkE9aJ0pK1zbNEdg+KuwSImK3GF9bn+gTw6Wq4jZ9UKu/tRztRlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
	b=WKrunwleA0OIIiCRJbGn6mmjfNzHJRhTORb1uzROrP6N6zdbWeiD++RsypjHFAs2hRpg
	 M2jnIcQjgjHlKrTGlGfefCPRIdy6FJ2BzlRLK2OaXvdfeqB1Zlhgvq6sq9YD2NSLrK2Kd
	 W0BZx2BYMrfJaKuhq9nEarom/IlT4ruEwVBndK4fWIbCh0u/nBZRsv/CFDBPOWyaILv+9
	 rc3CRHYExwjp07yHv4Q+73RbEe972d37LJvARafQDBS5BQZLLL3Qt/eW2Xh/qAkUahx6r
	 Fz+PgQWDd9yV/z7y0m4IUaNpQ3ksenwveB1QvrsxmdFqo0vmUCf7bdtCMBl7EZyMQJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wljG/pOd";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98EE606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 12:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98EE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wljG/pOd
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so1167709c88.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 04:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387015; x=1796991815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
        b=wljG/pOdHfMrAIVpb2yO4VaRzxyf5R8LRk7hBj9KcXjdt5mcePRQZmg8VNj1GLEAjF
         ATBoX+IAAjyansHjaMx7TLdEER/mICG+nNWLk1ijm6c2HoRrsK7whI+tgWArfQ+BR5h3
         TdzxpeOgLA5Kp5T2VNTyIqZRBCTyLf+bYWqg6EeJ+/upmvl1NBpR3u28hyif3T1Eleo7
         MqRbAqDXx2n+lHALf9rgRdF3Y/4eKst49wjacmGq7xkLi4RbbKNcFfxgDdEGgvlypiuc
         +2cUF0lo9Hljo/3wOgcYsuh+pSEezmy1y/QXo0vOjOpa0ah2HaXyJsAV6hlHNr809Cjb
         tFeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387015; x=1796991815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rHLlOahHvweBkVnR8R4ZcNNcioGtHUgx9Zj4SUp+LEA=;
        b=Mrb2nxV+/xkQWTiNC5Czd0CBYq0TcGhvskwOI43gbwCAzI0ktNLJ0/Jcq9CroLERk0
         Ieeqavdb9RmuZoDZLlxqS/sb36X7GoA8SIxQC50UK3bhh+nskkGyM2ziEswxUnkKBhZV
         0uZh01A+PPZHf3ZgRKxBWh8HoS/2TrPxZj913UGdfX13P15gm0HHcPhC1aJy4Qf3BwTj
         gepwcXJQY6Q+c5wI3FdihKR82qXV3h13LOUlx0cto+CFwXLJrjwNXTuhFQ4ImbiR3CpR
         rs0c7YRzKu4Nq9P6WlelYqCSeYN7OYg6y1/5TO0iM/TrtQb3Em+frgr4WUhgW6UCjX5q
         if/w==
X-Forwarded-Encrypted: i=1; AL+hErGsqGCtYvcSB2F2Tx/hAUtVT8y/LjRwtOeXvugKbv69/lQjOlH4O46trpmmL1gbtXmWwT1iLlrSYy6WPf3g0NU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cjQEgw8ff+o+FQrd9JIKtY9HT7SsYYJSOoNjRqrA2LMSfh+GQ
	qi/JA9pkdt4YxBo4rBgSBaFuJU+k+if7KpS5G/oKhGuaTP1kFWq/BR+p
X-Gm-Gg: AZFdTZd2GsviJJHtlyaCpNNs1CSA46vBIYThcOgFIVA1Zf2j6xfIfQu8iRpd5bQH5us
	YydcQweSRQu68T/o8O2UdGpjAFI+NBlQL6OvXejAFD1XuNx/uaQU1RjipgcOrvF2uZ5eJI4wTdn
	grofaFC7ZLYnFU2uheydUc7VNeckyaUomVqugkuaxTzE28w/4R4KfapG/1oOVY6KU3KstCEeiZd
	BIAnDAkVVbPIvjRhruNFaC5vsn5RLN69nfQ0BN/EoUEaJjFUsNj5dd6Rq7XwEbSzANykpGlofC/
	eLYI5PGR4raGReFHfK/hW8duw98dxmbpKjkMi2/e/NKfDCJp6a+5oGx4uelrjgzqvaE37PLPmQ+
	/eNhE2tiHJM3XsN4WeLafKYylX5xwxb93ecZdo+h+QOAmJ9DBx7cJ7oeRMhlDMjca8gpqmTeHCT
	magyrlwKP15PTPoTqVLs/OKT+kRqXE7WyxjJc4vyLi0G6mu2VyycdCi/luA6TbYgaU1msSjkFcV
	S5ah4EJC/dWhOtGVSPErSflIOLezMDYqpe+92Pt0mJPg7dPVE/3fHPVLm/XeAmQaIe63GFFkbEV
	F8pihDuuyBh5vjKnQcpyM9MY8KAjgjIrRkOcvInixkSetzEbaGRQL0nABcjooPt6/w==
X-Received: by 2002:a05:7022:b18a:10b0:1b5:87b6:2906 with SMTP id a92af1059eb24-1b5d70c37eemr1890729c88.13.1796387014633;
        Fri, 04 Dec 2026 04:23:34 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm7336851c88.5.2026.12.04.04.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:23:34 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Shuah Khan <shuah@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Hui Su <sh_def@163.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 1/2] sched_ext: idle: Don't stack a sync wakee behind a higher-class task
Date: Fri,  4 Dec 2026 12:23:24 +0000
Message-ID: <20261204122324.579433-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axJk5TQEcU73dz8O@gpd4>
References: <axJk5TQEcU73dz8O@gpd4>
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

Hi Andrea,

Thanks for the review. I agree that this doesn't fix the root cause,
but I looked at the callers and couldn't find a better fix that would
work upstream. pipe_write() and sock_def_readable() use a sync wakeup on
purpose, so that the reader runs soon, and at that point they can't
know whether the writer keeps running. fair copes with this:
select_idle_sibling() moves the wakee to an idle CPU when the waker's
CPU is busy. The ext shortcut picks the waker's CPU even while other
CPUs are idle, so behind an RT or DL waker, the wakee can wait for the
dl_server for up to about a second.

If you have a solution in mind, or can share the direction, I'm happy
to implement it. Or I can drop the patch if you prefer to keep it as it
is.

Thanks,
Hang
