Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051895;
	b=SNworjcfxi9QV2OpENEYQsFS1pck0DmOQq850r78D73O+F73i/hKjzDmcNTYIja92UV5
	 X/r6KB2GIQi39XWEq7boleUQJS7Cax9IBTIkF8gZMGSqHUe8u5AvZNbuxPnXlLYuCTIP3
	 xu1s661qmeAY9Qs+ijSBvvTwP/qTEsJ0vVg1l/LEMzI6ReM8s3pnExdIbTtYA7Rq7XJvR
	 xKoIIxgvzyddg5sFZPN/UPKn9Ou1sfL4+6+/ihMWxk9K7cdZ5OK912ios7GSHqZ5rbgbx
	 DyrRsO9VTnqvAlSEZt5HztqbaRqpVqERbOSg0lsIAG6Z+oKRgnIvNdPiFI/2pbdauxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ZMs8a/pSVQi181ivpGLwT3mNEpTEvN6AFcMte2y2wE=;
	b=Me4JMnZuAXd2rMOKaMq/l2KgG1XD1ABc0ejk3Y2a2rAqj2qLDkKB/b0djnJ2zuQE2Um9
	 dzqT4av+PnvRoMLdnB8mtGbwYErFJpm6yBIb8YHWdK6BCVloL2DspDXgDoWNzen2Wl0fc
	 4I+8iIX1LKEyD6Kx8tcgzHARpYjAdMEdH9dLjGU3LSy60pSngQzHqTm1w+PJEb2spS7FX
	 1r6rD1WxmxIm/bfeJAwbaT33tghqv2Vucm6W0Ssoh4rh0GhY9kfPa3OIJXbJsgvY5lQp3
	 QNfpgJ4hPvI8S0S5ORdpgX/eb4VYnHsmUJDwaPB8xvhdmeBDjKu9NpYw53JFhXq4yAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JCfu/QvK";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5A6606A329
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 15:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF5A6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCfu/QvK
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso4309145a91.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 07:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051894; x=1796656694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZMs8a/pSVQi181ivpGLwT3mNEpTEvN6AFcMte2y2wE=;
        b=JCfu/QvKTEMkapZxyH1mUzjznzs2ooJpTJUG1ICOO66DzN7wkpbhL36dOkUJj2R15b
         iRn+2FtNoxmo1G4qCSvLqy19gW4IYxj11ANSHJ/6xtk1aUN7EIP2h4ZLRh1WbNdATUJc
         Zw3HgdWYnGdL7CBmb/zwSu/OZv9qtCoWmmZr9gQcy9ONi/XdC93x2vvTa+bk2bh7Fyof
         GYe5J/N5mV+ZWJ33bqJgtl6tk938eXBZmGTxHS6BQk/pYcRGBf8G4xGDNsONz39qMvxh
         aBY1wMxyJ+f4/LtW7wzHBOophI0bBzjLpC4aTzQGIzLPdQvZDS8GIbOrSONsLMRs7e4C
         zhQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051894; x=1796656694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ZMs8a/pSVQi181ivpGLwT3mNEpTEvN6AFcMte2y2wE=;
        b=t+AcVn2f8k11GJJzSbuc+dS5grq+TABOY3GGWSP7PwYocuckQJ20S9sH4RA4bT/wJQ
         06HXptc0luTWsbSiC0sAYDJdyy3P3Ir9cETzKXULe5ARb0phsnbtb69jN1q1dTYAj/d3
         PXcY56dPEw9NOjZOKlmWe8ORsu1MfvckvW5swcw6bdM2I++OncEQWFdQMMHoK18MbbP2
         L2HRC7B2Q0pGecim7S7fTiqUzNYLBiUXWfYm0IARdpKYdaQdAA1vuCf544WIg2Kq8wgv
         lfpKBSDoRQkiAHne4PI12s6DPT2bEyMeyIxUIGbrvJVtq3gU0k5jfnIeO7MB9ourlKhM
         GOIQ==
X-Forwarded-Encrypted: i=1; AL+hErH1cj9mtJlQsOFXwZNGcr0We/qvyAEKX6Ss/9vPTxt1L+v15IGEE+1zcsmXxZzPMqXfo9tQf3A7Gfi0IQoqEQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z94EVw1L0TbsGjuAzAz/liNcpHFD+M71dE+PQiHD721HGuKA0NN
	+10a3R7sRajiG+2rzxvdpl3WUirNm1DUCi8GXEPYs9JSjcinwBIpRXBk
X-Gm-Gg: AZFdTZdYXi4cwvRtG1upvhBrQaekhs7oIn4dhJUteUwkyW86Ki95LmVXl3PN0mnLFb7
	eClBP6CWtojDIc3aBxZPIRLGeQwEI5NAjhPCnPBk1J+/zn50jcbU3ZYrFZ0V1sb6sU4nX/FKJnD
	EgFLMSnnlJ0zyj9kzZzllyHPazhGlNLJAtxtnsbzNsLDSBJ6CYjLiE8vdAdvYC/X3YOqFJLKMEf
	9F6J8k7Dat+TAYfx7MU19gFhBRgFyravqws7bLBNp6C6I96+R4pqOwYxyghnrdbEGlk42QdtZ3I
	azzahvytedSLkE6XdMqE6CmcZK2RODX5mKIB2VvzvOh6YhVs4GZsw3JW+phTen06YEXDkDTZJYY
	9qEzk7t9FxtYjAgXnHqjfH7gcJbyPaN3dQ+XmGU+SXLQutEG0nUX3igSnXDEIiRiWtwFhSu2hkp
	jch2X6APArQXoUHsSXtHRfCZBPstuwarzJFtyC4McCcI/4qxp2Ra7LQ9kBpYECtmobYaNReJf3y
	eFk+nAlBE0w2OWMzmQyJH8dNIUSzteFYLEnclu89DX7LaEyjlVqBN8UKPKIBeXJeJS/1CjK2/lL
	P6h7LkzQqIiIRidQt+yIJFq2sdpZ9AqO8RaBYHImRW9JA4rvbHh9LJv61llmChDl4vIC4r8=
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr30372029a91.4.1796051894211;
        Mon, 30 Nov 2026 07:18:14 -0800 (PST)
Received: from localhost (218-35-178-218.cm.dynamic.apol.com.tw. [218.35.178.218])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm54833941a91.13.2026.11.30.07.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:18:13 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: Serge Hallyn <serge@hallyn.com>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Jann Horn <jannh@google.com>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/capabilities: test_execve: drop supplementary groups
Date: Mon, 30 Nov 2026 23:18:05 +0800
Message-ID: <20261130151806.4145762-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111164645.260593-1-lylin1023@gmail.com>
References: <20261111164645.260593-1-lylin1023@gmail.com>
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

Hi Shuah,

Gentle ping on this one. It still applies cleanly to current mainline.

Thanks,
Kurt
