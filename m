Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109141;
	b=1WtjQO0dzJcL5kpTHTl0L+PsgjFb33S8JIWkWdlha+uPFkHlLRpZO+i5ozV8aa6xFfLu
	 c1iFhDoA9aVYlckN5hKJiMSfpXOUHNTGwU5FuJTBvijSbtLGuNS/XXAqkXuNXVeO2dVcJ
	 TSS0IPw8y7cH1Kn46RJY5lMQuBLLdS09eLtrfzrdQ+5xaOGs3pW+2F1p1G0ObSgqKUibg
	 WY7+eR4nHeKQhPMXsgG/IOJRHwpX9E7qVWKwXR7avfRDvEsUyYdeAyJKGxiGjEpf5gG75
	 B7EULidhGXgu/R4HNTX/L48OLZOW9yPpO7lmeuWCWG5GzkdjEbjOpQ+HsF2y1qrrhAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C/Pg2cqIlCTtgxo4YXnUvLycDq25+RMCWCZP9JnOpjs=;
	b=XeITIVQ/Lu6Rs2TQleNa07txDdMsNEK04Cvr+SJh3tqV5lBGfr973mpoyY2X9xTZUpM0
	 9xAFvxSEU0WYTqORVXm8Cgy1rz0hJ4m5pDNS7o3I1Rkw7HcNmsy+yu9xOduRz8yGmXgbI
	 Q+nezaE/rwETgq9VKNclp1uKZLW9xRBk6nMMTc47chguBCCV65QUpvbIMsEU4q/daG3Q8
	 bHmxoEWwh1mRs1iZNv8Nmil3WGxLBoojWJfzO3HTtx2qNjoUt8Y9lzkftws9XdMYCZ8xF
	 MjbNu8Crb3RwWVEADV/6SOMc7dj7Lg4bCc6munQC4k9R5x44XwIHtmSeNA6aLAkipiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E1kKDu/Q";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7DD606A692
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 07:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB7DD606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1kKDu/Q
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1ffcso1573123a12.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 23:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109137; x=1796713937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/Pg2cqIlCTtgxo4YXnUvLycDq25+RMCWCZP9JnOpjs=;
        b=E1kKDu/Q2wP0X6Izf2dIPyspjIoSZRRs45aByriMyx6YXJpYpbX6gQSBrHbWkZLut4
         v6D/qUnQLrzn0ROM7Q/pKF6Xto7brMVMqFOikwLYv5Fj5M4QuFxB8hsHjk9XyxAaOSIu
         /tvsjfcQHq0I4dneJFNAT7cYzsV2ZaVfDpUIbp8JUw06iGIgAt++dDVMuCtsEhfq+3ZS
         YagqDwZASLbzCmRm8E5uqQBnUJZeyf4cT1Jp+GsT3xdnJA9JxLPfpGVosZAGwJRi5w1G
         1vsk1HDqU2jRUs5mK80UM/5J/TsvGv/rwxnoiFU+nCPVS1BagDrrsHkXM7RdZ/JSl0p/
         cQnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109137; x=1796713937;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/Pg2cqIlCTtgxo4YXnUvLycDq25+RMCWCZP9JnOpjs=;
        b=x6pVsiDFiWJtsNz2cvKR9fb6FAP83LPT46ozVaqpI8f0dphs0M3RPjADjKQmHTnAvM
         6DdCsJthqOKbZA0O6kEomriQcBoe7Tc5tlG6KCrgPzLI0Ur9ve2O73dmO/KogXRlytuh
         YMCFFu/xC0vCXxrbePg9bvQZ2MXfmPVh/7/gwsX+aYqZ6YeDqTMeJBZNTSaq3ASYnw9N
         sfTbylsYifImsYJKu4v7+t8NnODQjpbCTdYJ0sRWNKOvaQO0LfsnXTqGZYXajDZeJZ8B
         yb/Ah2AF6JlXbqHS9Ef1Z9UmwWo1r75qULY+yiUcjwXFY7nHXfR/ZMEm8Nt202fEFnA5
         jQag==
X-Forwarded-Encrypted: i=1; AL+hErHhD+Iij/NI1HrqfQD0oxQmvVJchH5OqSzHmEi0cX74+bUB0v5kA94+RI4+Xx/txl2ZTzU68XEmeqKzh/swzQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kK6AzuG+WWxbM0A9S33o3i51qSy3Ft3QWOYvnwlIw8oenmssz
	8I/025scqe9SPG36c21seco8jSbwDcLyKAD9/IWDdvzugt8kfePZ8fFx
X-Gm-Gg: AZFdTZe1L8Ab/ACg8f+ILySE7tCbtDV0oUmpim8haG4lLbAg+FzggSX81CccmbjjyfQ
	6jKREwUrCGjAeLz30tVGxsV7yk4pRXYq8USmHkvRNfx8rk9qRITqMs7EKvzttblp/re57BU1Fzp
	/L8t0PMGLpzhukjxkgMkqc5MFIiQj1nXQ7N50SDk8xPAI3TosAV9PDd8e/KzdmEF2AN6ivuLq/6
	oeZDAcx/+UP1sFoge+0D1FJV4qf745Jyk7H0Qe8bKHIEipbpZ79XAnLWFzyeYX8bY+vXlNwyDJh
	Tvkh01N9RJPu87G/CKE8NBWRfl8ZCPa1XZr8V0ZbeSNSIntemEzaDYMUKVgbwjDSUobzXes8j98
	dzhZ7HtibVsWh7CA0QrMvcCtVQJW63bRFZYgY2eYOenmmr6lAthQX97BDUQi8Ukn9WD4Kr9+gl8
	uOvIaIcnGd8ZaMJxfGuoLHehfFGwYGgFlzTJnwADiGaQCEktE4Couzk9YJsSi2gYYr22FVE7hVo
	d9iHmXPSg2rn4lUtcBqe8VvrpIFXuJ1RgNvBNuTPuLjFf6DCal+ahbdOgd5nIj4zGaWyEpWVqPX
	pJR4+0bgPCelSb5ZrdbyDICnN/rTJ0zCiHg5iErGi+HY6UXcrCGmxZdtvoV+ehauUXPGP9MV
X-Received: by 2002:a17:906:bb12:b0:c52:3e7:c1d3 with SMTP id a640c23a62f3a-c5203e7cac6mr572626566b.0.1796109136795;
        Mon, 30 Nov 2026 23:12:16 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm593366066b.14.2026.11.30.23.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:12:16 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: tianyi@cloudflare.com,
	hangbin.liu@linux.dev
Cc: willemb@google.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: [PATCH net-next v8 0/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:12:04 +0100
Message-ID: <20261201071206.7311-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Four checks in tools/testing/selftests/net/veth.sh report failures
without setting ret, allowing the script to exit 0 even when a check
fails. Set ret=1 in chk_channels() and the three "bad setting"
negative tests identified by Tianyi during review of v2.

Patch 1 fixes the invalid TX channel test, which used nproc + 1
to determine an out-of-range value. However, nproc can be lower
than num_possible_cpus() when CPU affinity or cpusets restrict
a process, meaning the kernel may accept the requested queue count.
This could cause false failures on a correctly functioning
kernel once the propagation patch makes failures honest.

Use the kernel-reported max_tx + 1 instead, ensuring the
attempted value always exceeds the device's supported maximum.
Spotted by Sashiko AI review of v2.

---
v8:
  - Rebase onto current net-next (no content change); tags retained
    per Willem's request.
  - Add Hangbin's Reviewed-by on both patches (thanks!).
v7: https://lore.kernel.org/all/20261124214025.11603-1-emmaonana18@gmail.com/
  - Fix [1/2] subject numbering, lost in v6's send (reposting
    promptly to repair series threading; no content change).
v6: https://lore.kernel.org/all/20261124211645.5751-1-emmaonana18@gmail.com/
  - Squash the two propagation patches into one  and add
    Tianyi's tags.
v5: https://lore.kernel.org/all/20261121182217.4609-1-emmaonana18@gmail.com/
  - Retarget to net-next and drop the Fixes tags
  - Move the invalid-tx fix first, so no commit in the series can
    report a false failure on a correct kernel.
  - Fix the subject prefix on the invalid-tx patch, lost in v4's
    send.
v4: https://lore.kernel.org/all/20261119003003.40482-1-emmaonana18@gmail.com/
  - Patch 2: use if/else instead of "&& { ...; } ||" chains, keep
    lines within 80 columns (thanks Tianyi for the review).
  - Add patch 3 deriving the invalid tx value from the kernel maximum.
v3: https://lore.kernel.org/all/20261116084107.6675-1-emmaonana18@gmail.com/
  - Add Tianyi Gao's Tested-by to patch 1 (thanks!).
  - Add patch 2 fixing the remaining three checks.
v2: https://lore.kernel.org/all/20261115214702.50817-1-emmaonana18@gmail.com/
  - Correct Fixes tag to 1ec2230fc721.
v1: https://lore.kernel.org/all/20261115212117.48496-1-emmaonana18@gmail.com/
  - Initial posting.

Omokefe Emmanuel Onanaroghene (2):
  selftests: net: veth: derive invalid-tx test value from kernel max
  selftests: net: veth: propagate check failures to exit status

 tools/testing/selftests/net/veth.sh | 31 +++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

-- 
2.43.0

