Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730363;
	b=2QrjRGbjfzNXZuPmumhqhNfae0mqhDmCGarnaCIHkK284QoJW5iDagb1ZSnMPf36bumS
	 aqHN6qTawrvtAZUitQuO2rUvu/e+eg4igtk1Z+/ooxd1jwh8ZLFW9z65JILF5cw4mLuD7
	 8RPBSsCR1+DEaW4BD7lzxBxMb0mJQWnJvJRge1KSP0JKDLLcNv+DwqJCGIE+745ym8xpQ
	 Y6a5QMYC9ztlAfoJ9C18gh6x9zqO7nRmG0Mo2JXOOiwMnD8NRzQ6v4wu/BJMB5a9kZ63u
	 YkLs2MR03LukkoazSzZVRMZ1rFGyJyLX2onql3De4bqluef0ftKt2B+hBxpgFe8hMcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
	b=VP1xnrT4uO+DvAm4SAy+YDuWaiJ0+x+901VbYLn1W9rSr6aC3tW5z/iy2hLQsNkX1j1g
	 BkEnngZPR65L4idFzsZuvdIpiMaX6ZoXxpT8hkndOhMFFhFNehXtCQXzjfAsEXiIhnO46
	 aWhO4kdKLHMeQo13qhxLivUSmgwEBjilbG3FyW6yOJHt73f4p1YLY/WQui3you3yqKwm/
	 loEjyXQdxn2wC1dW902LdNrtJ/ByWxjxhdOxMbUbiz9XAg7Mdf6PPEVKm58XN/8qKrA1z
	 HF8PnHFEoclI6BTNIZUBLdVgzVQZUCqy4QC6BGLnKiHK9yIQeUFa6W4z+A/p7a++daA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woOfHo8W;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79F2606A334
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 11:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79F2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woOfHo8W
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2722026a91.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 03:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730362; x=1797335162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
        b=woOfHo8WuG0KWpg6xVJ8088TyPW3xjT3pRWthMtGI64C8/m0IwHECTAn4mSJFIhPSo
         qbCZrBxKN3tQKHLM3k5DSbM+xqjO7H0nPFIiamvTTQQBgIZpud+ngh/AjiLSchfK67Et
         bZ2fCHkLItQzuPrUOv4ZeyeoZSR/VYpwMHtRPQyR/4ZrR1dmkLgVjaad/RUTSwZxu5oy
         jb2qRkjP1+Yr8FTc95dzoHCE1cpLtxaN29Hoi//PkodBORzvP/ydDaqwhb7wsGjz12in
         cOD9I30053pVGnNtNpFeHss7jpU+43Fgsln76ywjV/TIvw17pgiqZY0ECqmw60XThglh
         ZvJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730362; x=1797335162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
        b=GTZYL2mz+WVUcZVzLpJtti0QwV0PdLjZMvtn4NOnJbXZs8/+agxjTH74m2zFVB+nbo
         /f+k17eQ0XluUDPBv+ufTLaux3SngRigtjeBRiTFazt4KiPnv/fy2xkJUxcD4eXkA/Da
         ZTTgZqrHKQ3Lhd3cDJk063DMQM1awx90XfgEl4UKzKI4pouA1WFB08RT+XwlikHYIxEJ
         uy/rfuUDJfB2dJZVhQ1xTJZKpqvw/JdUQ2DjGf9V4XYZVbvFkKOYawbui+d09x4lCx2u
         jz09Di8q1wOl8QXrjQ+LbJlrwGYSSmTURVlZAuZkX2c8CF8rW9HXRMSNeKPenQhvfsPr
         6jKA==
X-Forwarded-Encrypted: i=1; AL+hErG+VRypzT0iNkQNYbs0DUik6ocM20Wb500yrRZF1yNSZktFqco5GAkwHZtZlk6OjwWgg4PBxoeMpNXzQddbvr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKkJ5HDfZQC4OK1tVH7KCVyABFbC/wWdAFA5kJDQxbtu0JE3/M
	V8T6kcdYemaIe4G/93UZSaZ9OR1J+8Upk6KHSnnwrJyE/LRdaUw4biBJ
X-Gm-Gg: AZFdTZd9XnQ7WrK/qIopdLuKrOEO6ehCv5Lcq86vQ48QJNYsQ6wWlg0XdfvPwfPIj0K
	8QQrGgz3gUctU2o4wFwpSvtQgy+5tDaQufnVjVCinz0GnthVdMexQqbHJdVw8ryV0CM5waPw52G
	j9/6kzAidwhWZjeSPRAGrcmj1htf9ooiVUKhy1+q0JXU/U6ZefU//JCLjA/uv4k6N/Fo60J/aUj
	KpfHr97jXJJSHePvZoNl8ByI0heDLlI+Yg4Mfc9j6Eaop8UyMPeSuD840XStx3FxcZa4ry5Ho+M
	H3YDzc9JZ4X55k0bmj0aKV7lNQZe1S5ce2+Vhb2PFlJBwliB7ineaGPXGbiTVWVuEvzlO6yBJGz
	cxU2c1HiCtuMpwdB1GvHubQ8oSy82sJGPd64fa2KjC3BtF6sXmY8hOMevTsUOq6lbvsSd0eNiyU
	evMuXEFmAUVjDr9EwHDUIAmc1hioDJKW7oq2UHdPXHDsxfKK9xYJR/l9vblCyfKB7Ikro3rprln
	lWcKriYsk7hG8MeSfzJdKQKYmumvVZGuHXcXBNufW5iaThkJpRuMnQoTLtPEayTBa9Xs1aiPdK9
	Z/r02IDUSz5iW5479vqz8G/y685xrvS3JVJQxnUNLH30HXomc4AMGfK6Gb8OgPuO2JWhMlI=
X-Received: by 2002:a17:90b:2790:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5e069fbd4mr13249913a91.49.1796730362285;
        Tue, 08 Dec 2026 03:46:02 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:46:01 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: sashiko-bot@kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: Re: [PATCH v9 2/5] tracing: Use the stackmap from the ftrace stack recording path
Date: Tue,  8 Dec 2026 19:45:20 +0800
Message-Id: <20261208114521.1085474-2-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255814@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-3-lipengfei28@xiaomi.com> <sashiko-outbox-255814@kernel.org>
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

On Tue, 08 Dec 2026 05:40:59 +0000, sashiko-bot@kernel.org wrote:
> Does returning false here double-count dropped events in the ring buffer?

Yes. If the small TRACE_STACK_ID event cannot be reserved, the full
stack cannot be either, and the drop is counted twice. I'll return true
there in the next version.

> Can wiring ftrace_stackmap_get_cookie() into __ftrace_trace_stack() cause
> cross-CPU cmpxchg contention and cacheline false sharing on recurring stacks?

Same as the ref_count comment on patch 1.

-- Pengfei
