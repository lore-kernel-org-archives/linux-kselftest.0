Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400925;
	b=V+asLTAGEXvz0arG2FqGy7nvXQLBRqGwWVWyx0ji7/593qewvya34FOUNZ5GTdLa90L9
	 hUDBh1fJv8j0vqCQjvn2zWwHCDSrDXR6xjJmqFOxgxXRcC5JYlOJz987z6Pq/rrbN3yST
	 VHARi63kFtOiCNzbjOlgC63CP9SoaARifzT9jHLQ9AIWLvEg29eDqn2vMEyhXEq7vjCsy
	 i1AwpGXSDztTKcGqBXvsETDwP2454ufGa4xjKbNO2qsFVA8/Z3KdoDzp3p3FFtlUf8B6m
	 9RlJ4UFrI0dBt5Af6NrEKMoOAavcoMDIel/yitWlB2a05F6qJFcYU8Z0rDNZmCnRlkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
	b=PZSzS7GXFREG52YcVIGDTJjkA9APGOparKT0LT1gPLl7vqTNJTwoAaP8ZaPQ3IvNfBkV
	 wQS1ontq0ikY17ftkt83kDpn4IGXH7Dtz4IdJWAj8Z0jMlBLgC6UuVlg48xe7vmihdSa1
	 uDZ7vkVahC3SuVGYOf7+0hmxnA3kopsXLhKSjrBFZ0TfKt49E0GEI2HJug7lZEpzUEjoK
	 9H0OswnCn1AlLOY71co3N/N84OWJtxEU+XtQaa+mj7E26ut5m7p3R2fN0Ni2KrUP6QARc
	 GPrXq8jqyIEYqf8lICZIN9gy01/nrFW50sfqVIWfQwaWxclgxyyaN5ZLknFdWrMP8Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7a1jE7n;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D240F606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 16:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D240F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7a1jE7n
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387609bc451so26092eec.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 08:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400924; x=1797005724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
        b=U7a1jE7nIOi1Dedb2fP9ppZiEMLbTsfHQEbK4iIYrY5FqY/SqGRzDewM34qw4zfwrN
         /rbs7wqiFywsA7Kzr/jc1Y3XR68xzPj1ly9xZGypFYuyRZACGbSquqfOKVM7iKM8fahZ
         kI5v0fZgiUXNoZNHapyAMEwYQ9g+d0slXLhVANTdgIxXw4i4P3/EU8uRK54Nnjr4/riA
         l298hdLnrdZ3foeQBrZCWeRDf98QvSgG5xVtHGSStnGgdcHPlu2QMEpra11gmUmt6Kz5
         hO06Ued3XRShDzl34jKo3FC2HKOVF2zll207b0zEIo7QgcaKoWSAY4YzKMY3nnLKnryA
         /HtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400924; x=1797005724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z3RyWOZKScE2kBNw1ToiRBWTeQjP5GuwVdbJYV+c2mo=;
        b=IEnGhvByMT87NKAqCiDiOGm64FN0xxW0L7nXbZi0DYrSGbC8B3cT067XMj5fJ2dy+Y
         yCSmXE/b2HU9+D9bCg1RgygynHzHxG9wUC9E8tynyc09czMjeBK2/+D831YJTpTAhWGH
         GuY8X6WfQkwj46dGV2EBhCD0zQ9UyNQWfdc7uZ5T0yKwmigauLe+AaNcYAIDVwZoFDVR
         XD7hbKA5Oc3IKF8zDmBwFmjDOI7mZwZqb99hMVZw8rX1WzgmGncJNYhii4PTgq+D1a6r
         4w1//Mgx4XKjzXvVm/TU5OXVI6oLRV8Z5wLI+mwAYQSUCzKfg2UeHLcQMvqYhAtmCqwT
         SXjA==
X-Forwarded-Encrypted: i=1; AL+hErEqOLjPLPs4Ah8t1jLnM9ULw/g5YgSmxL+PdOp/hMXoLbztbxhFT7CVmMt24zJu4vglqkumopzVLoIOzIm084Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGapXhsroC92XnopW5k91ZwuFnY166dc9c/iR8EHh+aj1N/AKO2
	OdEmLG919nSGM0A2si8lUzfcxfCcHmkMmop+LEKWtYHwrik7dCaspyXj
X-Gm-Gg: AZFdTZe3HIe4L7fFrjdpC+TIJpIffLMiUwYtNoPYm4Ml9UlRhffrm+91r2dcv+Tik42
	/jhNh86Q2BrfLdTEBVa8V4qNIf3fAyEzCv0vATH5bqd5ks+q+2VrrZtMzFHPbRs32B/YArb/WKG
	eF4AaXPHzsBIp7+4VwLGPmxOMlxnNfMzDP7Sdf0zGFv67AiHF3mZ4SbW3717QTCjwYg6v1jZ7Tj
	8kdqXx0hOLssOTFGOtbXCEp7otT8HYtxiFKw5h+GQFXZNrkFX85t67ZyzMPgaumBhqBKEKpUZrv
	gaUri+4YTfhQ83AnqYTvmpmaucI0HHSsfGFtZeh7yln2HcikAM+L+tV34Ot+sJ3WTcok8q3Pz9R
	hNtTi1TpYCRxkSxpGUzfGUbIptZZCP4EIgLrJ2lwACZz5QoEda4xFSf/diIXZ0D4n/VG6AEK4hE
	KUdsdTspzYIqB0nWbjzAy7EsQT29PqrzAhff4fB7fi3JaI8AAYsu7CfI/cxN3Ohfkq3KM1lfy+m
	yAkiiJUjSLBGvag73Bkaww9Ksi8wGV830dmznCevstO8MV0GP6CMydIhB97pzJACrscCx+OF88j
	M1YZV2+CE/LTU2eYMVTQTFHW/jo2FTzbuIcKOPat0lcNDD5Z7sS/MoekQLUatm0ErF2n
X-Received: by 2002:a05:7300:c00d:20b0:385:7045:1736 with SMTP id 5a478bee46e88-38742da913cmr5610275eec.19.1796400923668;
        Fri, 04 Dec 2026 08:15:23 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm14258769eec.18.2026.12.04.08.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:15:23 -0800 (PST)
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
Date: Fri,  4 Dec 2026 16:15:15 +0000
Message-ID: <20261204161515.598479-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axLiLhjAB9KwpVjp@gpd4>
References: <20261120-scx-fix75-v1-1-254f782ff9b0@gmail.com> <axJk5TQEcU73dz8O@gpd4> <20261204122324.579433-1-hang.zhengyang1010@gmail.com> <axLiLhjAB9KwpVjp@gpd4>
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

Thanks for the explanation! I'll drop the patch then.

Best,
Hang
